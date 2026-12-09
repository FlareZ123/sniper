#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;
bool legal(int k,int s){return s>=0 && s%k<=s/k;}
struct Word { int idx; U bits; };
struct Result { long long patterns=0, leaves=0, nodes=0; };
// One fixed incidence matrix: enumerate exactly the loss vectors of
// independent choices of 0, k, or k+1 emitted edges per source.
bool check(int k,int t,int lo,int Q,const vector<int>& miss,Result& res){
 int radix=Q+1,space=1; vector<int> p(t),avail(t);
 for(int i=0;i<t;i++){p[i]=space;space*=radix;avail[i]=((1<<Q)-1)^miss[i];}
 sort(avail.begin(),avail.end());
 vector<int> losses{0}; vector<unsigned char> seen(space);
 for(int q=0;q<Q;q++){
  vector<int> inc{0}; int a=0;
  for(int i=0;i<t;i++)if(avail[i]>>q&1)a|=1<<i;
  for(int m=a;m;m=(m-1)&a){int n=__builtin_popcount((unsigned)m);if(n==k||n==k+1){int s=0;for(int i=0;i<t;i++)if(m>>i&1)s+=p[i];inc.push_back(s);}}
  vector<int> next;fill(seen.begin(),seen.end(),0);
  for(int x:losses)for(int y:inc)if(!seen[x+y]){seen[x+y]=1;next.push_back(x+y);}
  losses.swap(next);
 }
 // Scores above C+Q allow every possible loss. Retain the inclusion-minimal
 // loss masks for scores from lo to C+Q; all other masks contain one of these.
 vector<vector<int>> masks(t), labels(t);
 for(int i=0;i<t;i++){
  int degree=__builtin_popcount((unsigned)avail[i]); map<int,int> repr;
  for(int s=lo;s<=k*(k-1)+Q;s++){
   int m=0;for(int l=0;l<=degree;l++)if(legal(k,s-l))m|=1<<l;
   if(!repr.count(m))repr[m]=s;
  }
  for(auto [m,s]:repr){bool redundant=false;for(auto [n,u]:repr){(void)u;if(m!=n&&(m&n)==n)redundant=true;}if(!redundant){masks[i].push_back(m);labels[i].push_back(s);}}
 }
 int words=(losses.size()+63)/64; vector<vector<vector<U>>> filters(t);
 for(int i=0;i<t;i++){
  filters[i].assign(masks[i].size(),vector<U>(words));
  for(size_t j=0;j<losses.size();j++){
   int l=losses[j]/p[i]%radix;for(size_t a=0;a<masks[i].size();a++)if(masks[i][a]>>l&1)filters[i][a][j/64]|=U(1)<<(j%64);
  }
 }
 vector<vector<Word>> st(t+1);vector<int> scores(t);
 for(int w=0;w<words;w++){U x=~U(0);if(w==words-1&&losses.size()%64)x=(U(1)<<(losses.size()%64))-1;st[0].push_back({w,x});}
 auto dfs=[&](auto&&self,int i)->bool{
  ++res.nodes;
  if(st[i].empty()){
   cerr<<"FAIL k="<<k<<" t="<<t<<" lo="<<lo<<" Q="<<Q<<" missing masks=";for(int x:miss)cerr<<x<<",";
   cerr<<" score prefix=";for(int j=0;j<i;j++)cerr<<labels[j][scores[j]]<<",";cerr<<"\n";return false;
  }
  if(i==t){++res.leaves;return true;}
  // Permuting columns with identical availability preserves every loss vector.
  int start=i>0&&avail[i]==avail[i-1]?scores[i-1]:0;
  for(int a=start;a<(int)filters[i].size();a++){
   scores[i]=a;auto &out=st[i+1];out.clear();const auto &f=filters[i][a];
   for(auto w:st[i])if(U x=w.bits&f[w.idx])out.push_back({w.idx,x});
   if(!self(self,i+1))return false;
  }
  return true;
 };
 ++res.patterns;return dfs(dfs,0);
}
// All multisets of t column-missing bitmasks, every row missing exactly m,
// no column missed by every row. Quotient only by source permutations.
bool suite(int k,int t,int lo,int Q,int m,Result& total){
 vector<int> p(Q);iota(p.begin(),p.end(),0);vector<vector<int>> perms;
 do {vector<int> map(1<<Q);for(int a=0;a<(1<<Q);a++)for(int i=0;i<Q;i++)if(a>>i&1)map[a]|=1<<p[i];perms.push_back(map);}while(next_permutation(p.begin(),p.end()));
 vector<int> h,counts(Q);Result res;
 auto dfs=[&](auto&&self,int start,int remaining)->bool{
  if(remaining==0){
   if(any_of(counts.begin(),counts.end(),[&](int c){return c!=m;}))return true;
   for(const auto &perm:perms){vector<int> v;for(int a:h)v.push_back(perm[a]);sort(v.begin(),v.end());if(v<h)return true;}
   return check(k,t,lo,Q,h,res);
  }
  for(int a=start;a<(1<<Q)-1;a++){
   bool ok=true;for(int i=0;i<Q;i++)if(counts[i]+((a>>i)&1)>m||counts[i]+((a>>i)&1)+remaining-1<m)ok=false;
   if(!ok)continue;
   h.push_back(a);for(int i=0;i<Q;i++)counts[i]+=(a>>i)&1;
   if(!self(self,a,remaining-1))return false;
   h.pop_back();for(int i=0;i<Q;i++)counts[i]-=(a>>i)&1;
  }
  return true;
 };
 if(!dfs(dfs,0,t))return false;
 cout<<"k="<<k<<" t="<<t<<" floor="<<lo<<" Q="<<Q<<" m="<<m<<" patterns="<<res.patterns<<" leaves="<<res.leaves<<" nodes="<<res.nodes<<" PASS\n";
 total.patterns+=res.patterns;total.leaves+=res.leaves;total.nodes+=res.nodes;return true;
}
int main(){
 Result total;for(int k:{4,5}){
  int C=k*(k-1),D=(k+3)/2,Q=k+1;
  if(!suite(k,k+3,C-2-D,4,0,total))return 1; // j=2
  if(!suite(k,k+2,C-1-D,4,0,total))return 1; // j=1, full on T
  if(!suite(k,k+3,C-1-D,4,1,total))return 1; // j=1, one-miss padding
  if(!suite(k,k+1,C-D-2,Q,0,total))return 1; // j=0, two kernel vertices possible
  if(!suite(k,k+2,C-D,Q,1,total))return 1; // j=0, at most one kernel vertex
  if(!suite(k,k+3,C-D,Q,2,total))return 1; // j=0, no kernel
 }
 cout<<"PASS patterns="<<total.patterns<<" profiles="<<total.leaves<<" nodes="<<total.nodes<<"\n";
}
