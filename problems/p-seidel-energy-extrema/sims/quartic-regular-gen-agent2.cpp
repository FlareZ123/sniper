#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using U=__uint128_t; using Mask=uint32_t; using Graph=array<Mask,16>;
struct Hash { size_t operator()(U a)const {uint64_t x=(uint64_t)a,y=a>>64; x^=y+0x9e3779b97f4a7c15ull+(x<<6)+(x>>2);x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);} };
int N,D; long long calls=0;
int pc(Mask x){return __builtin_popcount(x);}int low(Mask x){return __builtin_ctz(x);} Mask all(){return (1u<<N)-1;}
using Part=vector<Mask>;
void refine(const Graph& a,Part &p){
 bool changed=true;while(changed){changed=false;Part q;q.reserve(N);
  for(Mask C:p){if(pc(C)==1){q.push_back(C);continue;}vector<pair<uint64_t,int>> vals; vals.reserve(pc(C));
   for(Mask s=C;s;s&=s-1){int v=low(s);uint64_t sig=0;for(Mask B:p)sig=(sig<<4)|pc(a[v]&B);vals.push_back({sig,v});}
   sort(vals.begin(),vals.end());for(size_t i=0;i<vals.size();){size_t j=i+1;Mask B=1u<<vals[i].second;while(j<vals.size()&&vals[j].first==vals[i].first){B|=1u<<vals[j].second;j++;}q.push_back(B);i=j;}
   if(q.back()!=C)changed=true;
  }p=move(q);
 }
}
U encode(const Graph&a,const Part&p){U x=0;int t=0;for(int i=0;i<N;i++)for(int j=0;j<i;j++,t++)if(a[low(p[i])]&p[j])x|=U(1)<<t;return x;}
void ir(const Graph&a,Part p,U &best){refine(a,p);if((int)p.size()==N){best=min(best,encode(a,p));return;}int k=-1;for(int i=0;i<(int)p.size();i++)if(pc(p[i])>1&&(k<0||pc(p[i])<pc(p[k])))k=i;Mask C=p[k],seen=0;
 for(Mask s=C;s;s&=s-1){int v=low(s);bool twin=false;for(Mask t=seen;t;t&=t-1){int w=low(t);if(((a[v]^a[w])&~((1u<<v)|(1u<<w)))==0){twin=true;break;}}if(twin)continue;seen|=1u<<v;Part q=p;q[k]=1u<<v;q.insert(q.begin()+k+1,C^(1u<<v));ir(a,move(q),best);}
}
U canon(const Graph&a){calls++;Part p;for(int d=D;d>=0;d--){Mask C=0;for(int i=0;i<N;i++)if(pc(a[i])==d)C|=1u<<i;if(C)p.push_back(C);}U best=~U(0);ir(a,move(p),best);return best;}
Graph decode(U x){Graph a{};int t=0;for(int i=0;i<N;i++)for(int j=0;j<i;j++,t++)if((x>>t)&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
bool feasible(const Graph&a,int &k){vector<int> r;Mask unfinished=0;k=0;for(int i=0;i<N;i++){int q=D-pc(a[i]);if(q<0)return false;if(q){r.push_back(q);unfinished|=1u<<i;}else k++;}sort(r.rbegin(),r.rend());int tot=accumulate(r.begin(),r.end(),0);if(tot%2)return false;int s=0;for(int i=1;i<=(int)r.size();i++){s+=r[i-1];int b=i*(i-1);for(int j=i;j<(int)r.size();j++)b+=min(i,r[j]);if(s>b)return false;}
 // If a completed connected component is already separated from other vertices, no connected completion.
 Mask remain=all();while(remain){Mask C=0,front=remain&-remain;while(front){C|=front;Mask z=0;for(Mask u=front;u;u&=u-1)z|=a[low(u)];front=z&~C;}if(!(C&unfinished)&&C!=all())return false;remain&=~C;}
 return true;}
string graph6(const Graph&a){string s(1,char(N+63));int bit=0,val=0;for(int i=0;i<N;i++)for(int j=0;j<i;j++){val=2*val+bool(a[i]&(1u<<j));if(++bit==6){s+=char(val+63);bit=val=0;}}if(bit)s+=char((val<<(6-bit))+63);return s;}
void generate(int n,int d,string file){N=n;D=d;calls=0;vector<unordered_set<U,Hash>> Q(N+1);Q[0].insert(0);auto t0=chrono::steady_clock::now();
 for(int k=0;k<N;k++){for(U id:Q[k]){Graph a=decode(id);int v=-1,need=0;Mask U0=0;for(int i=0;i<N;i++)if(pc(a[i])<D){U0|=1u<<i;if(v<0||pc(a[i])>pc(a[v]))v=i;}
   assert(pc(U0)==N-k&&v>=0);need=D-pc(a[v]);Mask cand=U0&~(1u<<v)&~a[v];
   // Unfinished vertices are independent, and equal adjacency masks make them interchangeable.
   vector<Mask> groups;while(cand){int w=low(cand);Mask g=0;for(Mask s=cand;s;s&=s-1){int j=low(s);if(a[j]==a[w])g|=1u<<j;}groups.push_back(g);cand&=~g;}
   auto rec=[&](auto&&self,int idx,int left,Mask chosen)->void{if(left==0){Graph b=a;b[v]|=chosen;for(Mask s=chosen;s;s&=s-1)b[low(s)]|=1u<<v;int j;if(feasible(b,j))Q[j].insert(canon(b));return;}if(idx==(int)groups.size())return;int cap=0;for(int i=idx;i<(int)groups.size();i++)cap+=pc(groups[i]);if(cap<left)return;Mask p=groups[idx],take=0;for(int c=0;c<=min(left,pc(p)+pc(take));c++){if(c) {Mask bit=p&-p;take|=bit;p^=bit;}self(self,idx+1,left-c,chosen|take);}};
   rec(rec,0,need,0);
  }
  cerr<<"n="<<N<<" k="<<k<<" states="<<Q[k].size()<<" final="<<Q[N].size()<<" calls="<<calls<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<'\n';Q[k].clear();Q[k].rehash(0);
 }
 ofstream out(file);for(U id:Q[N])out<<graph6(decode(id))<<'\n';cerr<<"DONE "<<N<<" "<<Q[N].size()<<"\n";
}
int main(int argc,char**argv){int n=stoi(argv[1]);generate(n,argc>2?stoi(argv[2]):4,argc>3?argv[3]:"/tmp/regular"+to_string(n)+".g6");}
