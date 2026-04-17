// 04_问答与演示查询.cypher

// Q1. 查看整张图谱
MATCH (n)-[r]->(m)
RETURN n, r, m
LIMIT 200;

// Q2. 哪些公司开发了哪些模型？
MATCH (c:Company)-[:DEVELOPS]->(m:Model)
RETURN c.name AS 公司, collect(m.name) AS 模型列表
ORDER BY size(collect(m.name)) DESC;

// Q3. 哪些模型适合“智能教育”？
MATCH (m:Model)-[:USED_IN]->(:Application {name:'智能教育'})
RETURN m.name AS 模型, m.open_source AS 是否开源, m.modality AS 模态
ORDER BY 模型;

// Q4. 哪些开源模型同时具备“中文能力”和“代码生成”？
MATCH (m:Model {open_source:'是'})-[:HAS_CAPABILITY]->(:Capability {name:'中文能力'})
MATCH (m)-[:HAS_CAPABILITY]->(:Capability {name:'代码生成'})
RETURN m.name AS 开源模型, m.size_level AS 规模;

// Q5. 哪些工具可以支持哪些模型？
MATCH (t:Tool)-[r:SUPPORTS]->(m:Model)
RETURN t.name AS 工具, collect(m.name) AS 支持模型
ORDER BY 工具;

// Q6. 哪些模型适合“出版与印刷辅助”？
MATCH (m:Model)-[:USED_IN]->(:Application {name:'出版与印刷辅助'})
RETURN m.name AS 模型, m.modality AS 模态, m.open_source AS 是否开源;

// Q7. 哪些模型最适合“智能体编排”？
MATCH (m:Model)-[:USED_IN]->(:Application {name:'智能体编排'})
MATCH (m)-[:HAS_CAPABILITY]->(:Capability {name:'推理规划'})
OPTIONAL MATCH (m)-[:HAS_CAPABILITY]->(k:Capability {name:'智能体工具调用'})
RETURN m.name AS 模型,
       count(k) AS 是否具备工具调用,
       m.open_source AS 是否开源
ORDER BY 是否具备工具调用 DESC, 模型;

// Q8. 哪些论文影响了当前模型生态？
MATCH (p:Paper)-[:INFLUENCES]->(m:Model)
RETURN p.title AS 论文, collect(m.name) AS 影响模型
ORDER BY size(collect(m.name)) DESC;

// Q9. 哪些应用场景需要哪些能力？（展示“需求建模”）
MATCH (a:Application)-[:NEEDS]->(k:Capability)
RETURN a.name AS 应用场景, collect(k.name) AS 所需能力
ORDER BY 应用场景;

// Q10. 一个简单的“推理型问答”示例：
// 问：哪些模型既具备推理规划能力，又可以用于智能教育？
// 这类查询并不是死记答案，而是通过图谱结构把条件组合出来。
MATCH (m:Model)-[:HAS_CAPABILITY]->(:Capability {name:'推理规划'})
MATCH (m)-[:USED_IN]->(:Application {name:'智能教育'})
RETURN m.name AS 推荐模型, m.modality AS 模态, m.open_source AS 是否开源;
