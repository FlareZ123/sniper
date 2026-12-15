#include <bits/stdc++.h>
using namespace std;using V=vector<int>;using I=long long;
struct Orbit{
 int n,m,kind,ecount,fcount; bool reduced; vector<pair<int,int>>edges;int pow3[22],pow4[9],idx[8][8];vector<V>perms,ep,cp;vector<int>id,rep;
 // kind=0 unrooted, 1 pair rooted target0, 2 vertex rooted target0
 Orbit(int n_,int kind_,bool reduced_):n(n_),kind(kind_),reduced(reduced_){memset(idx,-1,sizeof(idx));for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){idx[i][j]=idx[j][i]=edges.size();edges.emplace_back(i,j);}m=edges.size();pow3[0]=1;for(int i=1;i<=m;i++)pow3[i]=pow3[i-1]*3;pow4[0]=1;for(int i=1;i<=n;i++)pow4[i]=pow4[i-1]*4;ecount=pow3[m];fcount=pow4[n];
 V p(n);iota(p.begin(),p.end(),0);do{if(kind==1&&!(p[0]<2&&p[1]<2))continue;if(kind==2&&p[0]!=0)continue;V v(m);for(int i=0;i<m;i++)v[i]=idx[p[edges[i].first]][p[edges[i].second]];perms.push_back(p);ep.push_back(v);}while(next_permutation(p.begin(),p.end()));V c={0,1,2};do{if(kind&&c[0]!=0)continue;auto cc=c;cc.push_back(3);cp.push_back(cc);}while(next_permutation(c.begin(),c.end()));id.assign((I)ecount*fcount,-1);
 for(int s=0;s<(I)ecount*fcount;s++){
 if(id[s]>=0)continue;auto [a,h]=decode(s);if(kind==1&&(a[0]==0||h[0]==0||h[1]==0))continue;if(reduced&&kind&&any_of(h.begin()+(kind==1?2:1),h.end(),[](int x){return x!=3;}))continue;int i=rep.size();rep.push_back(s);for(auto &cs:cp){V b(m),hh(n);for(int j=0;j<m;j++)b[j]=cs[a[j]];for(int j=0;j<n;j++)hh[j]=cs[h[j]];for(int pi=0;pi<(int)perms.size();pi++){int k=0,l=0;for(int j=0;j<m;j++)k+=b[ep[pi][j]]*pow3[j];for(int j=0;j<n;j++)l+=hh[perms[pi][j]]*pow4[j];assert(id[k+l*ecount]==-1||id[k+l*ecount]==i);id[k+l*ecount]=i;}}
 }
 cerr<<"orbits n="<<n<<" kind="<<kind<<" count="<<rep.size()<<"\n";
 }
 pair<V,V>decode(int s){V a(m),h(n);int f=s/ecount;s%=ecount;for(int i=0;i<m;i++){a[i]=s%3;s/=3;}for(int i=0;i<n;i++){h[i]=f%4;f/=4;}return {a,h};}
};
int main(int argc,char**argv){int n=atoi(argv[1]);bool reduced=argc>=3&&string(argv[2])=="reduced";assert(n==4||n==5);Orbit full(n,0,reduced),pairr(n-1,1,reduced),vertr(n-1,2,reduced);cout<<pairr.rep.size()<<" "<<vertr.rep.size()<<" "<<full.rep.size()<<"\n";assert(all_of(full.id.begin(),full.id.end(),[](int x){return x>=0;}));
 vector<int>types;for(int r:vertr.rep){auto [a,h]=vertr.decode(r);types.push_back(h[0]==0?1:0);}for(int i:types)cout<<i;cout<<"\n";
 for(int ci=0;ci<(int)full.rep.size();ci++){
 auto [a,h]=full.decode(full.rep[ci]);map<int,pair<int,int>> counts;
 auto add=[&](Orbit &root,V &p,int c,int off,bool success){int code=0,fcode=0;for(int l=0;l<root.m;l++){auto [x,y]=root.edges[l];int z=(a[full.idx[p[x]][p[y]]]+3-c)%3;code+=z*root.pow3[l];}for(int l=0;l<root.n;l++){int z=(reduced&&((root.kind==1&&l>=2)||(root.kind==2&&l>=1)))||h[p[l]]==3?3:(h[p[l]]+3-c)%3;fcode+=z*root.pow4[l];}int ri=root.id[code+fcode*root.ecount];assert(ri>=0);counts[ri+off].first++;counts[ri+off].second+=success;};
 for(int v=0;v<n;v++)for(int i=0;i<n;i++)if(i!=v){
 for(int j=i+1;j<n;j++)if(j!=v)for(int c=0;c<3;c++)if(c!=a[full.idx[i][j]]&&h[i]!=c&&h[j]!=c){V p={i,j};for(int k=0;k<n;k++)if(k!=v&&k!=i&&k!=j)p.push_back(k);add(pairr,p,c,0,a[full.idx[i][v]]==c&&a[full.idx[j][v]]==c);}
 for(int c=0;c<3;c++){V p={i};for(int k=0;k<n;k++)if(k!=v&&k!=i)p.push_back(k);add(vertr,p,c,pairr.rep.size(),a[full.idx[i][v]]==c);}
 }
 for(auto [r,ct]:counts)cout<<r<<" "<<ci<<" "<<ct.first<<" "<<ct.second<<"\n";
 }}
