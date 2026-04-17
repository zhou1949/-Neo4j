from neo4j import GraphDatabase

URI = "bolt://localhost:7687"
USER = "neo4j"
PASSWORD = "请改成你自己的密码"

driver = GraphDatabase.driver(URI, auth=(USER, PASSWORD))

questions = {
    "1": ("哪些模型适合智能教育？",
          "MATCH (m:Model)-[:USED_IN]->(:Application {name:'智能教育'}) RETURN m.name AS 模型"),
    "2": ("哪些开源模型同时具备中文能力和代码生成？",
          "MATCH (m:Model {open_source:'是'})-[:HAS_CAPABILITY]->(:Capability {name:'中文能力'}) "
          "MATCH (m)-[:HAS_CAPABILITY]->(:Capability {name:'代码生成'}) RETURN m.name AS 模型"),
    "3": ("哪些模型适合出版与印刷辅助？",
          "MATCH (m:Model)-[:USED_IN]->(:Application {name:'出版与印刷辅助'}) RETURN m.name AS 模型"),
}

with driver.session() as session:
    print("AIGC 知识图谱问答演示")
    for key, (q, cypher) in questions.items():
        print(f"\n[{key}] {q}")
        result = session.run(cypher)
        for record in result:
            print(" -", record["模型"])

driver.close()
