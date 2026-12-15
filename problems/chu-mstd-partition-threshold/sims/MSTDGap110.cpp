#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using U=uint64_t;
int wt(U x){return __builtin_popcountll(x);}
std::vector<int> points(U mask){std::vector<int> a;while(mask){int i=__builtin_ctzll(mask);a.push_back(i);mask&=mask-1;}return a;}
// Deliberately use ordered point pairs and signed differences, not shifts of the set mask.
bool mstd29(U mask){if(!mask)return false;auto a=points(mask);U sums=0,diffs=0;for(int x:a)for(int y:a){sums|=U(1)<<(x+y);diffs|=U(1)<<(28+x-y);}return wt(sums)>wt(diffs);}
int excess(const std::vector<int>& a){std::set<int> s,d;for(int x:a)for(int y:a){s.insert(x+y);d.insert(x-y);}return int(s.size())-int(d.size());}
U chooseNext(U x){U low=x&(-x), ripple=x+low;return ripple|(((ripple^x)/low)>>2);}
U choose(int n,int k){U a=1;for(int j=1;j<=k;j++)a=a*(n+1-j)/j;return a;}
U maskOf(const std::vector<int>&a){U m=0;for(int x:a)m|=U(1)<<x;return m;}
void print(U m){std::cout<<"{";for(int x:points(m))std::cout<<x<<",";std::cout<<"}";}
int main(){
 std::array<std::vector<U>,11> pool;
 // Every nonempty set is a unique translate of a set containing 0.
 for(int k=1;k<=10;k++){
   U visited=0,normGood=0; U x=(U(1)<<(k-1))-1;
   do{
     U m=(x<<1)|1;++visited;
     if(mstd29(m)){
       ++normGood;int top=63-__builtin_clzll(m);
       for(int shift=0;shift+top<=28;shift++)pool[k].push_back(m<<shift);
     }
     if(k==1)break;
     x=chooseNext(x);
   }while(x<(U(1)<<28));
   assert(visited==choose(28,k-1));
   std::sort(pool[k].begin(),pool[k].end());assert(std::adjacent_find(pool[k].begin(),pool[k].end())==pool[k].end());
   std::cout<<"size "<<k<<" normalized "<<visited<<" normalized MSTD "<<normGood<<" translated MSTD "<<pool[k].size()<<"\n";
   if(k<=7)assert(pool[k].empty());
 }
 assert(pool[8].size()==32&&pool[9].size()==192&&pool[10].size()==664);
 // Sort each unordered partition by (size, mask), so the first two are enumerated uniquely.
 for(int n=24;n<=29;n++){
   U full=(U(1)<<n)-1;U pairs=0;std::set<std::array<U,3>> partitions;
   for(int a=8;3*a<=n;a++)for(int b=a;2*b<=n-a;b++)for(U A:pool[a])for(U B:pool[b]){
      if((A|B)&~full || (A&B) || (a==b && A>=B))continue;
      U C=full^(A|B);int c=wt(C);assert(c>=b);
      if(c==b && B>=C)continue;
      ++pairs;
      if(mstd29(C)){assert(partitions.insert({A,B,C}).second);assert(excess(points(A))>0&&excess(points(B))>0&&excess(points(C))>0);}
   }
   std::cout<<"n "<<n<<" pairs "<<pairs<<" partitions "<<partitions.size()<<"\n";
   assert(partitions.size()==(n==28?2:0));
   for(auto p:partitions){for(U a:p)print(a);std::cout<<"\n";}
 }
 // Verify short witnesses, including the tail's intermediate range, with literal integer sets.
 std::vector<int> a{0,2,3,4,7,11,12,14}, b{13,15,16,17,20,24,25,27};
 auto test=[&](int n,const std::vector<int>& A,const std::vector<int>& B){std::vector<int>C;for(int x=0;x<n;x++)if(std::find(A.begin(),A.end(),x)==A.end()&&std::find(B.begin(),B.end(),x)==B.end())C.push_back(x);assert(A.size()+B.size()+C.size()==size_t(n));assert(excess(A)>0&&excess(B)>0&&excess(C)>0);};
 test(28,a,b);b.insert(b.end(),{28,29});test(30,a,b);test(31,a,b);b={15,16,18,19,20,23,27,28,30,31};test(32,a,b);b.push_back(32);test(33,a,b);test(34,a,b);
 a={2,4,5,6,9,13,14,16};std::vector<int> h{3,5,6,10,13,14,15,17};
 for(int n=35;n<=63;n++){b.clear();for(int y:h)b.push_back(n-1-y);test(n,a,b);}
 // Recompute the three fringe missing-value lists directly.
 auto fringe=[](const std::vector<int>&holes){std::vector<int>f;for(int x=0;x<32;x++)if(std::find(holes.begin(),holes.end(),x)==holes.end())f.push_back(x);return f;};
 auto missing=[](const std::vector<int>&x,const std::vector<int>&y,int k){std::set<int>s;std::vector<int>m;for(int a:x)for(int b:y)s.insert(a+b);for(int j=0;j<k;j++)if(!s.count(j))m.push_back(j);return m;};
 auto l=fringe(a),r=fringe(h);assert(missing(l,l,32)==std::vector<int>{5});assert(missing(r,r,32).empty());assert(missing(l,r,16)==std::vector<int>{6});
 std::cout<<"All independently computed witnesses and fringe identities PASS\n";
}
