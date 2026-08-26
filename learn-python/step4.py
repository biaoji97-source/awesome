内容 = open("/home/user/awesome/readme.md", encoding="utf-8").read()
所有行 = 内容.splitlines()

目录项 = []   # 指向本文内部的,形如 (#platforms)
真条目 = []   # 指向外部网站的,形如 (https://...)

for 一行 in 所有行:
    if not 一行.startswith("- ["):
        continue                    # 不是条目,跳过,看下一行
    if "](#" in 一行:
        目录项.append(一行)
    elif "](http" in 一行:
        真条目.append(一行)

print("目录项:", len(目录项))
print("真正的列表条目:", len(真条目))
print("加起来:", len(目录项) + len(真条目), " (应该等于 645)")
