#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using Key=uint32_t;
using Prof=array<int,17>;
int mod(int x){ x%=17;return x<0?x+17:x; }
int inv(int a){for(int i=1;i<17;i++)if(mod(a*i)==1)return i;abort();}
int roots[289][289];
int crossing(int i,int j){int a=i/17,b=i%17,c=j/17,d=j%17;return a==c?17:mod((d-b)*inv(mod(a-c)));}
Key insert(Key k,int val){Key x=val+1, mask=0;int shift=0;while(((k>>shift)&31u) && ((k>>shift)&31u)<=x){shift+=5;mask=(1u<<shift)-1;}return (k&mask)|(x<<shift)|((k&~mask)<<5);}
Key enc(const vector<int>& a){Key k=0;for(int x:a)k=insert(k,x);return k;}
struct AData {int A;unordered_map<Key,vector<Prof>> full;array<unordered_set<Key>,6> ok;};
void loadPrefixes(AData& a,const vector<int>& r){for(int bits=0;bits<32;bits++){Key k=0;int n=0;for(int i=0;i<5;i++)if(bits>>i&1){k=insert(k,r[i]);n++;}a.ok[n].insert(k);}}
struct Search {
 const AData& a; array<long long,7> count{}; long long nonparallel=0; int line[6],s1; Key keys[6]{}; bool output;
 Search(const AData& a,bool output):a(a),output(output){}
 void dfs(int n,int start){count[n]++;if(n==6){if(output){printf("%d",a.A);for(int x:line)printf(" %d",x);puts("");}return;}
  for(int x=start;x<289;x++){if(x==line[0]||x==line[1])continue;Key old[6],nx[6],k=0;bool good=true;
   for(int i=0;i<n;i++){int t=roots[line[i]][x];nx[i]=insert(keys[i],t);if(!a.ok[n].count(nx[i])){good=false;break;}k=insert(k,t);if(!a.ok[i+1].count(k)){good=false;break;}}
   if(!good)continue;for(int i=0;i<n;i++){old[i]=keys[i];keys[i]=nx[i];}line[n]=x;keys[n]=k;dfs(n+1,x+1);for(int i=0;i<n;i++)keys[i]=old[i];
  }
 }
 void run(){line[0]=0;for(int t=0;t<17;t++){line[1]=17+mod(-t);keys[0]=keys[1]=insert(0,t);if(a.ok[1].count(keys[0]))dfs(2,1);}}
};
#ifndef SIX_GEOM_NO_MAIN
int main(int argc,char**argv){for(int i=0;i<289;i++)for(int j=0;j<289;j++)roots[i][j]=crossing(i,j);int N;cin>>N;bool output=argc>1&&atoi(argv[1]);int maxA=argc>2?atoi(argv[2]):N;long long total=0;for(int z=0;z<N;z++){AData a;int M;cin>>a.A>>M;for(int i=0;i<M;i++){vector<int> rr(5);for(int& t:rr)cin>>t;int n;cin>>n;vector<Prof> p(n);for(auto& v:p)for(int& x:v)cin>>x;a.full.emplace(enc(rr),p);loadPrefixes(a,rr);}if(z>=maxA)break;Search s(a,output);s.run();fprintf(stderr,"A=%d index=%d",a.A,z);for(int i=2;i<=6;i++)fprintf(stderr," %lld",s.count[i]);fprintf(stderr,"\n");total+=s.count[6];}fprintf(stderr,"total %lld\n",total);return 0;}
#endif
