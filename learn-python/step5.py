内容 = open("/home/user/awesome/readme.md", encoding="utf-8").read()
所有行 = 内容.splitlines()

统计 = {}          # 一个"字典":分类名 -> 数量
当前分类 = "(未分类)"

for 一行 in 所有行:
    if 一行.startswith("## "):           # 遇到二级标题 = 进入新分类
        当前分类 = 一行[3:]              # 去掉开头的 "## "
        统计[当前分类] = 0
    elif 一行.startswith("- [") and "](http" in 一行:
        if 当前分类 in 统计:
            统计[当前分类] += 1          # 给当前分类记一笔

# 按数量从多到少排序
排好的 = sorted(统计.items(), key=lambda 一对: 一对[1], reverse=True)

print("收录最多的 8 个分类:")
for 分类, 数量 in 排好的[:8]:
    print(f"  {数量:4d} 条   {分类}")

print()
print("合计:", sum(统计.values()), "条")
