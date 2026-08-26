# 井号开头的是"注释",给人看的,程序会跳过它

# 打开文件,把全部内容读进来,存到一个叫 内容 的盒子里
内容 = open("/home/user/awesome/readme.md", encoding="utf-8").read()

# 按换行符切开,变成一行一行的清单
所有行 = 内容.split("\n")

print("这个文件有", len(所有行), "行")
print("总共", len(内容), "个字符")
