#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int N=20;
struct Map { int n; array<vector<int>,N> rot; };
using Mask=uint32_t;
int idx(const vector<int>& a,int v){auto it=find(a.begin(),a.end(),v);assert(it!=a.end());return it-a.begin();}
vector<Mask> adjacency(const Map& m){vector<Mask>a(m.n);for(int i=0;i<m.n;i++)for(int j:m.rot[i])a[i]|=1u<<j;return a;}
void check(const Map&m){int d=0;for(int u=0;u<m.n;u++){const auto&r=m.rot[u];int k=r.size();assert(k>=3);d+=k;Mask seen=0;for(int i=0;i<k;i++){int v=r[i],w=r[(i+1)%k];assert(v!=u&&v>=0&&v<m.n&&!(seen&(1u<<v)));seen|=1u<<v;auto&s=m.rot[v];assert(s[(idx(s,u)+s.size()-1)%s.size()]==w);}}assert(d==6*m.n-12);}
Map split(const Map&m,int v,int i,int j){Map g=m;int w=m.n;g.n++;const auto&r=m.rot[v];int a=r[i],b=r[j];g.rot[v]={a,w,b};for(int p=j+1;p<(int)r.size();p++)g.rot[v].push_back(r[p]);for(int p=0;p<i;p++)g.rot[v].push_back(r[p]);g.rot[w]=vector<int>(r.begin()+i,r.begin()+j+1);g.rot[w].push_back(v);auto&A=g.rot[a];A.insert(A.begin()+idx(A,v),w);auto&B=g.rot[b];B.insert(B.begin()+idx(B,v)+1,w);for(int p=i+1;p<j;p++){auto&R=g.rot[r[p]];R[idx(R,v)]=w;}return g;}
// All rooted orientation-preserving traversal codes, minimized over both signs.
string canonical(const Map&m){int md=N,sd=N;for(int u=0;u<m.n;u++)md=min(md,(int)m.rot[u].size());for(int u=0;u<m.n;u++)if((int)m.rot[u].size()==md)for(int v:m.rot[u])sd=min(sd,(int)m.rot[v].size());string best;for(int s=0;s<m.n;s++)if((int)m.rot[s].size()==md)for(int t:m.rot[s])if((int)m.rot[t].size()==sd)for(int sign:{1,-1}){array<int,N>lab,orig,anchor;lab.fill(-1);lab[s]=0;lab[t]=1;orig[0]=s;orig[1]=t;anchor[s]=t;anchor[t]=s;int cnt=2;string code;code.reserve(7*m.n-12);for(int l=0;l<m.n;l++){assert(l<cnt);int u=orig[l],k=m.rot[u].size(),p=idx(m.rot[u],anchor[u]);for(int j=0;j<k;j++){int v=m.rot[u][(p+sign*j+k)%k];if(lab[v]<0){lab[v]=cnt;orig[cnt++]=v;anchor[v]=u;}code.push_back(char(lab[v]+1));}code.push_back(0);}assert(cnt==m.n);if(best.empty()||code<best)best=move(code);}return best;}
Map decode(const string&s){Map m{};for(unsigned char c:s){if(c==0)m.n++;else m.rot[m.n].push_back(c-1);}return m;}
int maxcomp(const vector<Mask>&a,Mask alive,int cutoff=100){int mx=0;while(alive){Mask x=alive&-alive,seen=x;while(x){int u=countr_zero(x);x&=x-1;Mask z=a[u]&alive&~seen;seen|=z;x|=z;}int c=popcount(seen);mx=max(mx,c);if(mx>cutoff)return mx;alive&=~seen;}return mx;}
bool balanced(const vector<Mask>&a,int k){int n=a.size(),r=n-k;if(r<=1)return true;Mask all=(1u<<n)-1,alive=(1u<<r)-1;int h=(r+1)/2;while(alive<=all){if(maxcomp(a,alive,h)<=h)return true;Mask x=alive&-alive,y=alive+x;alive=(((alive&~y)/x)>>1)|y;}return false;}
int radius(const vector<Mask>&a){int n=a.size(),res=n;Mask all=(1u<<n)-1;for(int u=0;u<n;u++){Mask reach=1u<<u;for(int r=0;r<res;r++){if(reach==all){res=r;break;}Mask x=reach;while(x){int v=countr_zero(x);x&=x-1;reach|=a[v];}}}return res;}
void dump(const vector<Mask>&a){for(Mask x:a)cout<<x<<",";cout<<"\n";}
bool iso_rec(const vector<Mask>&a,const vector<Mask>&b,vector<int>&p,Mask used){int n=a.size(),i=p.size();if(i==n)return true;for(int j=0;j<n;j++)if(!(used>>j&1)&&popcount(a[i])==popcount(b[j])){bool ok=true;for(int q=0;q<i;q++)if((a[i]>>q&1)!=(b[j]>>p[q]&1)){ok=false;break;}if(ok){p.push_back(j);if(iso_rec(a,b,p,used|(1u<<j)))return true;p.pop_back();}}return false;}
int main(int argc,char**argv){int limit=argc>1?atoi(argv[1]):12;assert(limit<=N);Map tetra{4,{{{1,2,3},{0,3,2},{0,1,3},{0,2,1}}}};check(tetra);unordered_set<string> cur{canonical(tetra)};vector<Mask> target{2334,2085,107,213,393,3654,684,1880,3217,1248,2976,1315};for(int n=4;n<=limit;n++){long long failures=0,sharp=0,rad[20]={},bad[20]={};for(const auto&s:cur){Map m=decode(s);check(m);auto a=adjacency(m);int r=radius(a);rad[r]++;if(n<=12&&!balanced(a,min(n,r+3))){failures++;bad[r]++;if(n==12){vector<int>p;assert(iso_rec(a,target,p,0));for(int k=0;k<=5;k++)assert(!balanced(a,k));assert(balanced(a,6));int edges=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(a[u]>>v&1){auto b=a;b[u]^=1u<<v;b[v]^=1u<<u;assert(balanced(b,5));edges++;}assert(edges==30);}}if(n>=13&&r==2&&!balanced(a,6)){sharp++;if(sharp<=5)dump(a);}}cout<<"n="<<n<<" total="<<cur.size()<<" fails="<<failures<<" radius=";for(int r=0;r<n;r++)if(rad[r])cout<<r<<":"<<rad[r]<<",";cout<<" r2_s7="<<sharp<<endl;if(n<12)assert(failures==0);if(n==12)assert(failures==1);if(n==limit)break;unordered_set<string>next;for(const auto&s:cur){Map m=decode(s);for(int u=0;u<n;u++)for(int i=0;i<(int)m.rot[u].size();i++)for(int j=i+1;j<(int)m.rot[u].size();j++){Map g=split(m,u,i,j);check(g);next.insert(canonical(g));}}cur=move(next);}}
