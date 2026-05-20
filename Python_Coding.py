class Solution:
    def longestPalindrome(self, s: str) -> str:
        arr=[]
        tempString=""
        count=1
        i=0
        j=i+1
        while(i<=len(s) and j<=len(s)):
            print("Looping for values", i, j)
            if(s[i]==s[j]):
                print("Appending", s[i:count+1])
                arr.append(s[i:count+1])
                i+=1
                j=i+1
                count=1
                if(i>len(s) or j>len(s)):
                    break
                continue
            else:
                print("Inside else", s[i:count+1])
                count+=1
                j+=1
                if(j>=len(s)):
                    break
                continue
        for i in arr:
            print(i)
        return tempString

a = Solution()
a.longestPalindrome("babad")