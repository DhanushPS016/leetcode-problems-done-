class Solution(object):
    def twoSum(self, nums, target):
        """
        :type nums: List[int]
        :type target: int
        :rtype: List[int]
        """
        for i in range(len(nums)):
            for j in range(i+1,len(nums)):
               total=nums[i]+ nums[j]
               if total==target: 
                return [i, j]
        return []
        
print(Solution().twoSum([2,7,11,15],9))
        
