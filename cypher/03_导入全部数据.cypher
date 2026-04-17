// 03_导入全部数据.cypher
// 使用前请先把压缩包里的 import 文件夹下所有 CSV 文件复制到 Neo4j 安装目录的 import 文件夹中。
// 例如：D:\neo4j-community-2026.xx.x\import\companies.csv

// 1) 导入公司
LOAD CSV WITH HEADERS FROM 'file:///companies.csv' AS row
MERGE (c:Company {id: row.c_id})
SET c.name = row.name,
    c.country = row.country,
    c.category = row.category;

// 2) 导入模型
LOAD CSV WITH HEADERS FROM 'file:///models.csv' AS row
MERGE (m:Model {id: row.m_id})
SET m.name = row.name,
    m.release_year = toInteger(row.release_year),
    m.modality = row.modality,
    m.open_source = row.open_source,
    m.size_level = row.size_level,
    m.alias = row.alias;

// 3) 导入工具
LOAD CSV WITH HEADERS FROM 'file:///tools.csv' AS row
MERGE (t:Tool {id: row.t_id})
SET t.name = row.name,
    t.tool_type = row.tool_type,
    t.remark = row.remark;

// 4) 导入能力
LOAD CSV WITH HEADERS FROM 'file:///capabilities.csv' AS row
MERGE (k:Capability {id: row.cap_id})
SET k.name = row.name,
    k.level = row.level;

// 5) 导入应用场景
LOAD CSV WITH HEADERS FROM 'file:///applications.csv' AS row
MERGE (a:Application {id: row.a_id})
SET a.name = row.name,
    a.industry = row.industry,
    a.description = row.description;

// 6) 导入论文
LOAD CSV WITH HEADERS FROM 'file:///papers.csv' AS row
MERGE (p:Paper {id: row.p_id})
SET p.title = row.title,
    p.year = toInteger(row.year),
    p.venue = row.venue,
    p.topic = row.topic;

// 7) 导入全部关系
LOAD CSV WITH HEADERS FROM 'file:///relations.csv' AS row
MATCH (a {id: row.source})
MATCH (b {id: row.target})
FOREACH (_ IN CASE row.rel_type WHEN 'DEVELOPS' THEN [1] ELSE [] END |
    MERGE (a)-[r:DEVELOPS]->(b)
    SET r.note = row.note
)
FOREACH (_ IN CASE row.rel_type WHEN 'HAS_CAPABILITY' THEN [1] ELSE [] END |
    MERGE (a)-[r:HAS_CAPABILITY]->(b)
    SET r.note = row.note
)
FOREACH (_ IN CASE row.rel_type WHEN 'USED_IN' THEN [1] ELSE [] END |
    MERGE (a)-[r:USED_IN]->(b)
    SET r.note = row.note
)
FOREACH (_ IN CASE row.rel_type WHEN 'SUPPORTS' THEN [1] ELSE [] END |
    MERGE (a)-[r:SUPPORTS]->(b)
    SET r.weight = toFloat(CASE WHEN row.weight = '' THEN '0' ELSE row.weight END),
        r.note = row.note
)
FOREACH (_ IN CASE row.rel_type WHEN 'INFLUENCES' THEN [1] ELSE [] END |
    MERGE (a)-[r:INFLUENCES]->(b)
    SET r.note = row.note
)
FOREACH (_ IN CASE row.rel_type WHEN 'NEEDS' THEN [1] ELSE [] END |
    MERGE (a)-[r:NEEDS]->(b)
    SET r.note = row.note
);

// 8) 查看全图
MATCH (n)-[r]->(m)
RETURN n, r, m
LIMIT 200;
