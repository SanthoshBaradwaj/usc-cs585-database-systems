class Solution:
    def reverse(self, x: int) -> int:
        result = 0
        s,r=0,0
        temp=x
        x = abs(x)
        while(x>0):
            r=x%10
            s=(s*10)+r
            x=x//10
        result=s
        if(temp<0):
            result=(s*(-1))  
        if(not(result >= -2**31 and result<= (2**31)-1)):
            result = 0
        return result

a =Solution()
print(a.reverse(2147483648))