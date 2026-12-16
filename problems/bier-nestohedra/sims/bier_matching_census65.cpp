#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;using U=uint32_t;using W=uint64_t;
int n=6,R;vector<int> extras,b;array<bool,64> present;array<long long,7> total{},good{},pairgood{},colorcount{},noSSgood{};unordered_map<W,W> canonCache;map<W,array<int,4>> out;vector<array<int,64>> permMap;
int pc(U x){return __builtin_popcount(x);}int ctz(U x){return __builtin_ctz(x);}
W dual(W f){W g=0;for(int x=0;x<=R;x++)if(!(f>>(R^x)&1))g|=W(1)<<x;return g;}
W canonical(W f){auto it=canonCache.find(f);if(it!=canonCache.end())return it->second;W ans=f;vector<W> orbit;for(W a:{f,dual(f)}){for(auto &p:permMap){W t=0;for(W x=a;x;x&=x-1)t|=W(1)<<p[__builtin_ctzll(x)];orbit.push_back(t);ans=min(ans,t);}}for(W a:orbit)canonCache[a]=ans;return ans;}
void compute(const vector<int>&b,vector<U>&h,array<U,12>&adj){int m=b.size();adj.fill(0);h.clear();for(int i=0;i<m;i++)for(int j=0;j<i;j++){int a=b[i],d=b[j];if((a&d)? ((a|d)!=a&&(a|d)!=d):present[a|d]){U q=(1u<<i)|(1u<<j);h.push_back(q);adj[i]|=1u<<j;adj[j]|=1u<<i;}}
 auto dfs=[&](auto&&self,int start,int un,U mask,int cnt)->void{
  if(cnt>=2&&present[un]){if(cnt>=3){bool ok=true;for(U s=(mask-1)&mask;s;s=(s-1)&mask){if(pc(s)<2)continue;int u=0;for(U t=s;t;t&=t-1)u|=b[ctz(t)];if(present[u]){ok=false;break;}}if(ok)h.push_back(mask);}return;}
  for(int i=start;i<m;i++)if(!(un&b[i])&&!(adj[i]&mask))self(self,i+1,un|b[i],mask|(1u<<i),cnt+1);
 };dfs(dfs,0,0,0,0);
}
W ideal(const vector<U>&h,int m,U col,const array<U,12>&adj){array<int,12> lab;lab.fill(-1);int idx=0;U full=(1u<<m)-1;for(int i=0;i<m;i++)if(lab[i]<0){U cross=adj[i]&((col>>i&1)?full^col:col);if(cross){int j=ctz(cross);assert(lab[j]<0);lab[i]=lab[j]=idx++;}}
 for(int i=0;i<m;i++)if(lab[i]<0)lab[i]=idx++;assert(idx==n);int support=0;for(int i=0;i<m;i++)if(col>>i&1)support|=1<<lab[i];vector<int> ban;for(U e:h)if((e&col)==e){int x=0;for(U t=e;t;t&=t-1)x|=1<<lab[ctz(t)];ban.push_back(x);}
 W f=0;for(int x=support;;x=(x-1)&support){bool ok=true;for(int y:ban)if((x&y)==y){ok=false;break;}if(ok)f|=W(1)<<x;if(x==0)break;}return f;
}
void visit(){int m=b.size(),k=m-n;total[k]++;vector<U>h;array<U,12>adj;compute(b,h,adj);U full=(1u<<m)-1;array<int,12> p;iota(p.begin(),p.end(),0);auto find=[&](int i){while(i!=p[i])i=p[i];return i;};
 for(U x:h)if(pc(x)>=3){int i=ctz(x);for(U t=x&(x-1);t;t&=t-1)p[find(ctz(t))]=find(i);}
 vector<U> parts;for(int i=0;i<m;i++)if(find(i)==i){U part=0;for(int j=0;j<m;j++)if(find(j)==i)part|=1u<<j;parts.push_back(part);}
 bool found=false,noss=false;U sm=(1u<<n)-1;
 auto eval=[&](U col,bool record)->bool{int cuts=0,ss=0,nn=0;for(int i=0;i<m;i++){U x=adj[i]&((col>>i&1)?full^col:col);if(x&&(x&(x-1)))return false;if(x){cuts++;if(i<n&&(x&sm))ss++;if(i>=n&&(x&~sm))nn++;}}
 if(cuts!=2*k)return false;if(!record)return true;assert(!(ss&1)&&!(nn&1));ss/=2;nn/=2;assert(nn<=ss);if(ss==0)noss=true;found=true;colorcount[k]++;
 W f=ideal(h,m,col,adj);W cf=canonical(f);auto it=out.find(cf);if(it==out.end())out[cf]={k,ss,nn,1};else{it->second[1]=min(it->second[1],ss);it->second[2]=min(it->second[2],nn);it->second[3]++;}return true;};
 auto dfs=[&](auto&&self,int i,U col)->void{if(i==(int)parts.size()){eval(col,true);return;}self(self,i+1,col);self(self,i+1,col|parts[i]);};dfs(dfs,1,0);
 if(found){good[k]++;pairgood[k]++;if(noss)noSSgood[k]++;return;}
 for(U col=0;col<(1u<<(m-1));col++)if(eval(col,false)){pairgood[k]++;cerr<<"PAIR_ONLY FALSE POSITIVE n="<<n<<" B";for(int x:b)cerr<<" "<<x;cerr<<" color "<<col<<"\n";break;}
}
void gen(int start){visit();if((int)b.size()==2*n)return;for(int i=start;i<(int)extras.size();i++){int x=extras[i];bool ok=true;for(int j=n;j<(int)b.size();j++)if((x&b[j])&&!present[x|b[j]]&&(x|b[j])!=x){ok=false;break;}if(!ok)continue;b.push_back(x);present[x]=true;gen(i+1);present[x]=false;b.pop_back();}}
int main(int argc,char**argv){if(argc>1)n=atoi(argv[1]);assert(n>=2&&n<=6);R=(1<<n)-1;vector<int> perm(n);iota(perm.begin(),perm.end(),0);do{array<int,64> mp{};for(int i=0;i<=R;i++)for(int j=0;j<n;j++)if(i>>j&1)mp[i]|=1<<perm[j];permMap.push_back(mp);}while(next_permutation(perm.begin(),perm.end()));present[R]=1;for(int i=0;i<n;i++){b.push_back(1<<i);present[1<<i]=true;}for(int i=1;i<R;i++)if(pc(i)>1)extras.push_back(i);sort(extras.begin(),extras.end(),[](int a,int b){return pc(a)!=pc(b)?pc(a)>pc(b):a<b;});gen(0);
 cout<<"n="<<n<<" k total valid pair_only colorings no_SS\n";for(int k=0;k<=n;k++)cout<<k<<" "<<total[k]<<" "<<good[k]<<" "<<pairgood[k]<<" "<<colorcount[k]<<" "<<noSSgood[k]<<"\n";cout<<"canonical ideals="<<out.size()<<"\n";ofstream f("census"+to_string(n)+".txt");for(auto [k,v]:out){f<<k;for(int x:v)f<<" "<<x;f<<"\n";}}
