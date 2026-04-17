// 05_答辩演示顺序.cypher
// 你上课演示时，按下面顺序一条一条执行即可。

// 第1步：展示全图
MATCH (n)-[r]->(m) RETURN n,r,m LIMIT 200;

// 第2步：展示公司 -> 模型
MATCH (c:Company)-[:DEVELOPS]->(m:Model)
RETURN c.name, m.name;

// 第3步：展示模型 -> 能力
MATCH (m:Model)-[:HAS_CAPABILITY]->(k:Capability)
RETURN m.name, collect(k.name);

// 第4步：展示模型 -> 应用场景
MATCH (m:Model)-[:USED_IN]->(a:Application)
RETURN m.name, collect(a.name);

// 第5步：展示“问答”
MATCH (m:Model)-[:HAS_CAPABILITY]->(:Capability {name:'推理规划'})
MATCH (m)-[:USED_IN]->(:Application {name:'智能教育'})
RETURN m.name AS 推荐给智能教育的模型;

// 第6步：展示“开源模型部署”
MATCH (t:Tool)-[:SUPPORTS]->(m:Model {open_source:'是'})
RETURN t.name, collect(m.name);

// 第7步：展示“论文影响关系”
MATCH (p:Paper)-[:INFLUENCES]->(m:Model)
RETURN p.title, collect(m.name);
