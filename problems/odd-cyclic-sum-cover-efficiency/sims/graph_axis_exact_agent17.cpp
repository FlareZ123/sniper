#include <algorithm>
#include <bit>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;using U=uint64_t;
int p,q,d,k;Mask full,D,C,zeroReq;vector<vector<pair<int,int>>> pairs;vector<int> unitsP,unitsQ;vector<vector<int>> colors;vector<pair<int,int>> stab;U nodes,leaves,failed;bool found=false;int pc(Mask m){return popcount(m);}int fst(Mask m){return countr_zero(m);}int lst(Mask m){return 31-countl_zero(m);}Mask bit(int a){return 1u<<a;}
Mask rot(Mask m,int a){a%=q;if(a<0)a+=q;return ((m<<a)|(m>>(q-a)))&full;}
Mask sum(Mask a,Mask b){if(pc(a)>pc(b))swap(a,b);Mask z=0;while(a&&z!=full){int i=fst(a);a&=a-1;z|=rot(b,i);}return z;}
Mask affine(Mask m,int a,int b){Mask z=0;while(m){int i=fst(m);m&=m-1;z|=bit((a*i+b)%q);}return z;}
// Required colors must have a matching into the pairs. For a tight Hall set all
// pairs touching that set must receive a color in the set. Restrict only by
// these necessary conditions, not by an unjustified simultaneous assignment.
bool hall(const vector<Mask>& poss,Mask req,vector<Mask>& sup){int n=poss.size(),r=pc(req);if(r>n)return false;sup=poss;if(!r)return true;Mask adj[32], reqbit[32];int j=0;for(Mask m=req;m;m&=m-1){reqbit[j]=bit(fst(m));Mask a=0;for(int i=0;i<n;++i)if(poss[i]&reqbit[j])a|=bit(i);if(!a)return false;adj[j++]=a;}Mask unions[1<<16],cm[1<<16];unions[0]=cm[0]=0;for(int s=1;s<(1<<r);++s){int b=fst(s),t=s&(s-1);unions[s]=unions[t]|adj[b];cm[s]=cm[t]|reqbit[b];int count=pc(unions[s]),need=pc(s);if(count<need)return false;if(count==need){for(Mask a=unions[s];a;a&=a-1){int i=fst(a);sup[i]&=cm[s];if(!sup[i])return false;}}}return true;}
bool filter(vector<Mask>& dom,int u,bool& changed){const auto& P=pairs[u];int n=P.size();vector<Mask> poss(n),all(n,0),sup;for(int j=0;j<n;++j){auto[a,b]=P[j];poss[j]=sum(dom[a],dom[b]);}Mask vals=u?dom[u]:1,good=0;for(Mask w=vals;w;w&=w-1){int v=fst(w);Mask req=u?rot(D,v):zeroReq;if(hall(poss,req,sup)){good|=bit(v);for(int j=0;j<n;++j)all[j]|=sup[j];}}if(!good)return false;if(u&&good!=dom[u]){dom[u]=good;changed=true;}for(int j=0;j<n;++j){auto[a,b]=P[j];Mask A=0,B=0;for(Mask w=dom[a];w;w&=w-1){int x=fst(w);Mask z=dom[b]&rot(all[j],-x);if(z){A|=bit(x);B|=z;}}if(!A||!B)return false;if(A!=dom[a]){dom[a]=A;changed=true;}if(B!=dom[b]){dom[b]=B;changed=true;}}return true;}
bool propagate(vector<Mask>& dom){bool change=true;while(change){change=false;int lo=fst(dom[1]),hi=lst(dom[1]);for(int x:unitsP)if(x!=1){Mask a=dom[x]&(~0u<<lo);if(!a)return false;if(a!=dom[x]){dom[x]=a;change=true;}hi=min(hi,lst(dom[x]));}Mask b=dom[1]&((1u<<(hi+1))-1);if(!b)return false;if(b!=dom[1]){dom[1]=b;change=true;}
 for(int u=0;u<p;++u)if(!filter(dom,u,change))return false;
 }return true;}
bool canonical(const vector<Mask>& dom){for(int a:unitsP)for(auto [c,b]:stab){if(a==1&&c==1&&b==0)continue;for(int x=1;x<p;++x){int y=x*a%p;if(pc(dom[x])!=1||pc(dom[y])!=1)break;int v=(c*fst(dom[y])+b)%q,w=fst(dom[x]);if(v<w)return false;if(v>w)break;}}return true;}
void dfs(vector<Mask> dom){++nodes;if(!propagate(dom)||!canonical(dom)){++failed;return;}int x=0,best=100;for(int i=1;i<p;++i){int n=pc(dom[i]);if(n>1&&n<best){best=n;x=i;}}if(!x){++leaves; // Independent full direct check, including the zero fiber.
 vector<pair<int,int>> A;for(int i=1;i<p;++i)A.push_back({i,fst(dom[i])});for(int y=0;y<q;++y)if(C&bit(y))A.push_back({0,y});vector<int> cov(p*q);for(int i=0;i<(int)A.size();++i)for(int j=0;j<i;++j)cov[((A[i].first+A[j].first)%p)*q+(A[i].second+A[j].second)%q]=1;if(count(cov.begin(),cov.end(),1)!=p*q){cerr<<"INTERNAL INVALID LEAF\n";exit(4);}cout<<"FOUND p="<<p<<" q="<<q<<" d="<<d<<" D="<<D<<" C:";for(int y=0;y<q;++y)if(C&bit(y))cout<<' '<<y;cout<<" f:";for(int i=1;i<p;++i)cout<<' '<<fst(dom[i]);cout<<" nodes="<<nodes<<endl;found=true;return;}
 for(Mask w=dom[x];w&&!found;w&=w-1){auto z=dom;z[x]=bit(fst(w));dfs(move(z));}}
int main(int argc,char**argv){if(argc!=4)return 1;p=stoi(argv[1]);q=stoi(argv[2]);d=stoi(argv[3]);if(p<5||p%2!=1||q<3||q%2!=1||q>16||gcd(p,q)!=1||d<1||d>q||d>(p-3)/2)return 2;full=(1u<<q)-1;pairs.resize(p);for(int u=0;u<p;++u)for(int a=1;a<p;++a){int b=(u-a+p)%p;if(b>a)pairs[u].push_back({a,b});}for(int a=1;a<p;++a)if(gcd(a,p)==1)unitsP.push_back(a);for(int a=1;a<q;++a)if(gcd(a,q)==1)unitsQ.push_back(a);int orbits=0;U totalNodes=0;for(D=1;D<=full&&!found;++D){if(pc(D)!=d)continue;bool canon=true;for(int a:unitsQ)for(int b=0;b<q;++b)if(affine(D,a,b)<D)canon=false;if(!canon)continue;++orbits;C=full^D;Mask cover=0;for(int a=0;a<q;++a)if(C&bit(a))for(int b=a+1;b<q;++b)if(C&bit(b))cover|=bit((a+b)%q);zeroReq=full^cover; if(pc(zeroReq)>(p-1)/2)continue;
 stab.clear();for(int a:unitsQ)for(int b=0;b<q;++b)if(affine(D,a,b)==D)stab.push_back({a,b});vector<Mask> dom(p,full);dom[0]=0;for(int v=0;v<q;++v){for(auto [a,b]:stab)if((a*v+b)%q<v){dom[1]&=~bit(v);break;}}
 nodes=leaves=failed=0;dfs(dom);totalNodes+=nodes;cout<<"ORBIT p="<<p<<" q="<<q<<" d="<<d<<" D="<<D<<" nodes="<<nodes<<" leaves="<<leaves<<" failed="<<failed<<endl;
 }cout<<"DONE p="<<p<<" q="<<q<<" d="<<d<<" orbits="<<orbits<<" nodes="<<totalNodes<<" found="<<found<<" complete="<<!found<<endl;}
