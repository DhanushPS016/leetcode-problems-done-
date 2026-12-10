class Solution(object):
    def isPalindrome(self, x):
        """
        :type x: int
        :rtype: bool
        """
        if x<0:
            return False
        y=x
        res=0
        while y > 0:
            rem=y%10
            res=rem+res*10
            y=y//10
        return x==res
    
sol=Solution()
print (sol.isPalindrome(121))

