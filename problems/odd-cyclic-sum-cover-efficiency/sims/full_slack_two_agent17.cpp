#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;using U=uint64_t;
int p,c,d,baseD,J,k,slack;vector<vector<vector<int>>> caps;Mask full;vector<vector<pair<int,int>>> pairs;vector<int> mids;vector<pair<int,int>> transforms;vector<Mask> dom0;vector<int> base;
U nodes=0,leaves=0,failed=0;vector<vector<int>> patterns;bool stop=false;int pc(Mask m){return popcount(m);}int first(Mask m){return countr_zero(m);}Mask bit(int a){return 1u<<a;}
Mask rot(Mask m,int a){a%=d;if(a<0)a+=d;return ((m<<a)|(m>>(d-a)))&full;}
Mask sum(Mask a,Mask b){if(pc(a)>pc(b))swap(a,b);Mask z=0;while(a&&z!=full){int v=first(a);a&=a-1;z|=rot(b,v);}return z;}
// All pairs for a target are disjoint, with midpoint excluded. For given
// midpoint residue, each projected color has fixed capacity. Hall constraints
// for subsets of colors are necessary and sufficient for the pair assignment.
bool filter(vector<Mask>& dom,int u,bool& changed){int mid=mids[u];const auto&P=pairs[u];vector<Mask> poss(k),support(k,0);int num[1024]={};for(int i=0;i<k;++i){auto[x,y]=P[i];poss[i]=sum(dom[x],dom[y]);if(!poss[i])return false;++num[poss[i]];}
 for(int b=0;b<d;++b)for(int s=0;s<=int(full);++s)if(s&(1<<b))num[s]+=num[s^(1<<b)];
 Mask good=0;for(Mask v=dom[mid];v;v&=v-1){int a=first(v);for(const auto&cap:caps[a]){vector<Mask> sup=poss;bool ok=true;for(Mask s=1;s<full;++s){if(num[s]>cap[s]){ok=false;break;}if(num[s]==cap[s]){for(int i=0;i<k;++i)if(poss[i]&~s){sup[i]&=~s;if(!sup[i]){ok=false;break;}}if(!ok)break;}}
  if(ok){good|=bit(a);for(int i=0;i<k;++i)support[i]|=sup[i];}}}
 if(!good)return false;if(good!=dom[mid]){dom[mid]=good;changed=true;}
 for(int i=0;i<k;++i){auto[x,y]=P[i];Mask A=0,B=0;for(Mask v=dom[x];v;v&=v-1){int a=first(v);Mask w=dom[y]&rot(support[i],-a);if(w){A|=bit(a);B|=w;}}if(!A||!B)return false;if(A!=dom[x]){dom[x]=A;changed=true;}if(B!=dom[y]){dom[y]=B;changed=true;}}
 return true;}
bool total(vector<Mask>&dom,bool&changed){vector<Mask> pre(p+1),suf(p+1);pre[0]=suf[p]=1;for(int x=0;x<p;++x)pre[x+1]=sum(pre[x],dom[x]);if(!(pre[p]&1))return false;for(int x=p-1;x>=0;--x)suf[x]=sum(dom[x],suf[x+1]);for(int x=0;x<p;++x){Mask z=sum(pre[x],suf[x+1]),a=0;for(Mask v=dom[x];v;v&=v-1){int i=first(v);if(z&bit((d-i)%d))a|=bit(i);}if(!a)return false;if(a!=dom[x]){dom[x]=a;changed=true;}}return true;}
bool propagate(vector<Mask>&dom){bool change=true;while(change){change=false;if(!total(dom,change))return false;for(int u=1;u<p;++u)if(!filter(dom,u,change))return false;}return true;}
bool canonical(const vector<Mask>&dom){for(auto[a,b]:transforms){if(a==1&&b==1)continue;for(int x=0;x<p;++x){int y=a*x%p;if(pc(dom[x])!=1||pc(dom[y])!=1)break;int v=(b*first(dom[y]))%d,w=first(dom[x]);if(v<w)return false;if(v>w)break;}}return true;}
void dfs(vector<Mask>dom){++nodes;if(!propagate(dom)||!canonical(dom)){++failed;return;}int x=-1,best=100;for(int i=0;i<p;++i){int n=pc(dom[i]);if(n>1&&n<best){best=n;x=i;}}if(x<0){++leaves;vector<int> f(p);for(int i=0;i<p;++i)f[i]=first(dom[i]);if(accumulate(f.begin(),f.end(),0)%d)abort();for(int u=1;u<p;++u){vector<int>h(d);for(auto[x,y]:pairs[u])++h[(f[x]+f[y])%d];bool ok=false;for(const auto&cap:caps[f[mids[u]]]){bool yes=true;for(int j=0;j<d;++j)if(h[j]!=cap[1<<j])yes=false;if(yes)ok=true;}if(!ok)abort();}patterns.push_back(f);cout<<"PATTERN d="<<d<<" nodes="<<nodes<<" f=";for(int v:f)cout<<v<<',';cout<<endl;if(d==c)stop=true;return;}for(Mask v=dom[x];v&&!stop;v&=v-1){auto z=dom;z[x]=bit(first(v));dfs(move(z));}}
int main(int argc,char**argv){if(argc<3)return 1;p=atoi(argv[1]);c=atoi(argv[2]);if(gcd(p,c)!=1||c>10)return 2;k=(p-1)/2;slack=k-c;if(slack<1||slack>2)return 2;pairs.resize(p);mids.resize(p);for(int u=1;u<p;++u)for(int x=0;x<p;++x){int y=(u-x+p)%p;if(x<y)pairs[u].push_back({x,y});else if(x==y)mids[u]=x;}vector<int>levels;int v=c;for(int e=2;e<=v;++e)while(v%e==0){levels.push_back(e);v/=e;}vector<vector<int>>prev(1,vector<int>(p,0));baseD=1;for(int e:levels){d=baseD*e;full=(1u<<d)-1;J=(c*(c-1)/2)%d;caps.assign(d,{});for(int a=0;a<d;++a){int r=(2*d-a-J)%d;for(int x=0;x<d;++x)for(int y=(slack==2?x:0);y<(slack==2?d:1);++y)if((x+y)%d==r){vector<int> cap(1<<d);for(int s=0;s<(1<<d);++s)cap[s]=(c/d)*pc(s)+bool(s&bit(x))+(slack==2&&bool(s&bit(y)));caps[a].push_back(move(cap));}}patterns.clear();U totalnodes=0,totalfailed=0;int ct=0;for(const auto&f:prev){base=f;dom0.assign(p,0);for(int x=0;x<p;++x)for(int a=0;a<d;++a)if(a%baseD==base[x])dom0[x]|=bit(a);transforms.clear();for(int a=1;a<p;++a)if(gcd(a,p)==1)for(int b=1;b<d;++b)if(gcd(b,d)==1){bool ok=true;for(int x=0;x<p;++x)if(b*base[a*x%p]%baseD!=base[x]){ok=false;break;}if(ok)transforms.push_back({a,b});}nodes=leaves=failed=0;if(argc>=4 && baseD==1){int z=atoi(argv[3]);dom0[0]=bit(z/d);dom0[1]=bit(z%d);}dfs(dom0);totalnodes+=nodes;totalfailed+=failed;cout<<"LIFT d="<<d<<" base="<<++ct<<" nodes="<<nodes<<" leaves="<<leaves<<" failed="<<failed<<endl;if(stop)break;}cout<<"LEVEL d="<<d<<" bases="<<ct<<" patterns="<<patterns.size()<<" nodes="<<totalnodes<<" failed="<<totalfailed<<" found="<<stop<<endl;if(stop)return 0;if(patterns.empty())return 0;prev=patterns;baseD=d;}return 0;}
