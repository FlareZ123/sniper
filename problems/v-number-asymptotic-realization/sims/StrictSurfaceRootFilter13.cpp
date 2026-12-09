#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <vector>
using namespace std;
using U=uint32_t;using B=uint64_t;
int d;U full;vector<U> independentMasks,ep;
int pc(B s){return __builtin_popcountll(s);}int low(B s){return __builtin_ctzll(s);}
B bit(int i){return B(1)<<i;}
using Adj=array<B,64>;
struct Root{vector<U> masks;Adj g{},possible{};int n,N;};
// Mandatory graph: all central adjacencies exact, all X-X overlaps <=1 forced.
Root build(vector<U> m){Root r;r.masks=move(m);r.n=r.masks.size();r.N=d+1+r.n;
 for(int i=0;i<d;++i)r.g[i]=bit((i+d-1)%d)|bit((i+1)%d)|bit(d);r.g[d]=full;
 for(int x=0;x<r.n;++x){int j=d+1+x;r.g[j]=r.masks[x];for(int i=0;i<d;++i)if(r.masks[x]>>i&1)r.g[i]|=bit(j);for(int y=0;y<x;++y)if(pc(r.masks[x]&r.masks[y])<=1){r.g[j]|=bit(d+1+y);r.g[d+1+y]|=bit(j);}}
 return r;
}
// Check known graph at all vertices, not only central-cycle vertices. A known link cycle cannot be extended.
bool links(const Root&r){for(int i=0;i<r.N;++i){B ids=r.g[i],todo=ids;while(todo){B seen=todo&-todo,front=seen;int ec=0;while(front){int j=low(front);front&=front-1;B nn=r.g[j]&ids;int deg=pc(nn);if(deg>2)return false;ec+=deg;B add=nn&~seen;seen|=add;front|=add;}if(ec==2*pc(seen)){if(seen!=ids||pc(seen)<d)return false;}else if(ec!=2*(pc(seen)-1))return false;todo&=~seen;}}
 return true;
}
// Test local edge saturation and new triangle counts, enough to soundly bound all potential adjacencies.
// A set of asserted neighbors S of a new vertex must have induced maximum degree <=2; existing edges in S gain one common neighbor.
bool extension(const Root&r,B S){for(B x=S;x;x&=x-1){int i=low(x);B z=r.g[i]&S;if(pc(z)>2)return false;for(;z;z&=z-1){int j=low(z);if(j<i&&pc(r.g[i]&r.g[j])>=2)return false;}}
 // Cycles in the new link also cannot be extended and must have size at least d.
 B todo=S;while(todo){B seen=todo&-todo,front=seen;int ec=0;while(front){int j=low(front);front&=front-1;B nn=r.g[j]&S;ec+=pc(nn);B add=nn&~seen;seen|=add;front|=add;}if(ec==2*pc(seen)&&(seen!=S||pc(seen)<d))return false;todo&=~seen;}
 return true;
}
// Adding an edge uv to the partial graph (u,v outside) cannot exceed codegree of uv or of any other asserted edge.
bool canedge(const Root&r,int u,int v){B z=r.g[u]&r.g[v];if(pc(z)>2)return false;for(;z;z&=z-1){int k=low(z);if(pc(r.g[u]&r.g[k])>=2||pc(r.g[v]&r.g[k])>=2)return false;}return true;}
// Fast rejection of all missing witnesses using only necessary conditions; returns false only on contradiction.
// The witnesses may be existing or freshly introduced with any independent mask.
bool obligations(Root&r){r.possible=r.g;for(int u=d+1;u<r.N;++u)for(int v=d+1;v<u;++v)if(!(r.g[u]&bit(v))&&canedge(r,u,v)){r.possible[u]|=bit(v);r.possible[v]|=bit(u);}
 // For every required witness set T, prefilter existing and new candidates. Only use obligations with no eligible existing vertex.
 // Each obligation is a subset of old vertices which must be adjacent to a witness.
 vector<B> obs;
 for(int u=0;u<r.N;++u)for(int v=u+1;v<r.N;++v)if(r.g[u]&bit(v)){
  if(pc(r.g[u]&r.g[v])>=2)continue;
  if(!(r.possible[u]&r.possible[v]&~(r.g[u]&r.g[v])))obs.push_back(bit(u)|bit(v));
 }
 for(int u=0;u<r.N;++u)for(int v=u+1;v<r.N;++v)if(!(r.possible[u]&bit(v)))for(int w=v+1;w<r.N;++w)if(!(r.possible[u]&bit(w))&&!(r.possible[v]&bit(w))){B c=r.g[u]&r.g[v]&r.g[w],p=r.possible[u]&r.possible[v]&r.possible[w];if(pc(c)>=2)continue;if(pc(p)>=2)continue;if((bit(u)|bit(v)|bit(w))&bit(d))return false;obs.push_back(bit(u)|bit(v)|bit(w));}
 if(obs.empty())return true;
 // A witness outside must have exact mask T, and has mandatory neighbors among X with overlap <=1. For each mask test the union of mandatory and target edges.
 vector<pair<U,B>> pool;for(U s:independentMasks){B S=s;for(int x=0;x<r.n;++x)if(pc(s&r.masks[x])<=1)S|=bit(d+1+x);if(extension(r,S))pool.emplace_back(s,S);}
 for(B t:obs){if(t&bit(d))return false;bool ok=false;for(auto [s,S]:pool){if((t&full&~s)==0&&extension(r,S|t)){ok=true;break;}}if(!ok)return false;}
 return true;
}
int main(int argc,char**argv){d=stoi(argv[1]);full=(1u<<d)-1;for(U s=0;s<=full;++s)if(!(s&(((s<<1)&full)|(s>>(d-1)))))independentMasks.push_back(s);
 ifstream in(argv[2]);ofstream out(argv[3]);if(!in||!out)return 1;string line;uint64_t n=0,n1=0,n2=0;
 while(getline(in,line)){stringstream ss(line);vector<U>m;U s;while(ss>>s)m.push_back(s);if(m.empty())continue;++n;Root r=build(move(m));if(links(r)){++n1;if(obligations(r)){++n2;out<<line<<'\n';}}if(n%1000000==0)cerr<<n<<" links="<<n1<<" viable="<<n2<<"\n";}
 cerr<<"PASS D="<<d<<" roots="<<n<<" links="<<n1<<" viable="<<n2<<"\n";
}
