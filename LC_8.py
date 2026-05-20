class Solution:
    def myAtoi(self, s: str) -> int:
        s = s.lstrip()
        result=""
        inti=0
        temp= s.split()
        print(temp)
        if(temp[0].isalpha()):
            print("alpha")
            return 0         
        if(s[0]=="-"):
            result=s
        if(s[0]=="+"):
            result=s[1:]
        if((s[0]=="+" and s[1]=="-") or (s[1]=="+" and s[0]=="-")):
            return 0
        print(temp[0])
        # if(int(temp[0])):
        #     dummy = temp[0].split(".") 
        #     result = dummy[0]
        if(temp[0].isdigit()):
            result = temp[0]        
        else:
            for i in range(0, len(s)):
                if(i>0 and not(s[i].isdigit())):
                    return 0
        if int(result) > ((2**31)-1):
            inti=(2**31)
        elif int(result) < (-2**31):
            inti = (-2**31)
        else:
            inti = int(result)
        return inti
        
        
        
a = Solution()
# print(a.myAtoi("-+31"))        
# print(a.myAtoi("-3.14"))   
print(a.myAtoi("3.14159")) 
print(a.myAtoi("4193 with 1")) 
print(a.myAtoi("0000000-42"))   
# print(a.myAtoi("-9999999999999999999999")) 
        