内容 = open("/home/user/awesome/readme.md", encoding="utf-8").read()

# splitlines() 更聪明,不会因为结尾的换行多切出一个空行
所有行 = 内容.splitlines()
print("行数:", len(所有行))

# 现在找出所有的列表条目。规律是:这些行都以 "- [" 开头
条目 = []
for 一行 in 所有行:            # 把每一行拿出来看一遍
    if 一行.startswith("- ["):  # 如果它以 "- [" 开头
        条目.append(一行)       # 就收进 条目 这个清单里

print("列表条目:", len(条目), "条")
print()
print("头三条长这样:")
for 一条 in 条目[:3]:
    print("   ", 一条)
