#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using I=unsigned __int128;
using P=std::vector<I>;
const int B=74;
const int cut[12]={0,49,45,41,38,34,30,27,23,23,19,16};
P H[B+1],K[B+1],J[B+1];
uint64_t total=0,ones=0,noones=0,dp[B+1]={1};
P add(const P&a,const P&b,int shift=0){P c(std::max(a.size(),b.size()+shift));for(size_t i=0;i<a.size();++i)c[i]+=a[i];for(size_t i=0;i<b.size();++i)c[i+shift]+=b[i];return c;}
P mul(const P&a,const P&b){P c(a.size()+b.size()-1);for(size_t i=0;i<a.size();++i)for(size_t j=0;j<b.size();++j)c[i+j]+=a[i]*b[j];return c;}
void linear(P &p,int m){p.push_back(0);for(int j=int(p.size())-1;j>=1;--j)p[j]+=m*p[j-1];}
I at(const P&p,int i){return i>=0&&i<int(p.size())?p[i]:0;}
void verify(const P&u,const P&k,const P&j,int r,bool hasone){
 bool down=false;I prev=0;
 int top=std::max(int(u.size())-1,int(k.size()));
 if(!hasone)top=std::max(top,int(j.size())+r);
 for(int i=0;i<=top;++i){I ki=at(k,i-1),ji=hasone?0:at(j,i-1-r);assert(ki>=ji);I v=at(u,i)+ki-ji;
 if(v<prev)down=true; if(down&&v>prev){std::cerr<<"VALLEY\n";std::abort();}prev=v;}
 ++total;if(hasone)++ones;else ++noones;
}
void visit(int s,int maxleg,const P&u,const P&k,const P&j){
 P ur=u,kr=k;
 for(int r=0;s+2*r<=B;++r){int n=s+2*r;int cap=r<=2?74:r==3?60:56;
 if(n>0&&n<=cap)verify(ur,kr,j,r,false);
 if(n+1<=cut[1]){P ua=ur;for(int a=1;a<=11&&n+a<=cut[a];++a){linear(ua,1);verify(ua,kr,j,r,true);}}
 if(n+2<=B){linear(ur,2);linear(kr,2);}
 }
 for(int l=std::min(maxleg,B-s);l>=3;--l)visit(s+l,l,mul(u,H[l]),mul(k,K[l]),mul(j,J[l]));
}
int main(){H[0]={1};H[1]={1,1};H[2]={1,2};K[1]={1};J[1]={0};
 for(int l=3;l<=B;++l)H[l]=add(add(H[l-1],H[l-2],1),H[l-3],2);
 for(int l=2;l<=B;++l){K[l]=add(H[l-1],H[l-2],1);J[l]=add(P{0},H[l-2],1);}
 for(int l=3;l<=B;++l)for(int n=l;n<=B;++n)dp[n]+=dp[n-l];
 uint64_t expect0=0,expect1=0;for(int n=1;n<=B;++n)for(int r=0;2*r<=n;++r)if(n<=(r<=2?74:r==3?60:56))expect0+=dp[n-2*r];
 for(int a=1;a<=11;++a)for(int n=a;n<=cut[a];++n)for(int r=0;2*r<=n-a;++r)expect1+=dp[n-a-2*r];
 visit(0,B,P{1},P{1},P{1});assert(noones==expect0&&ones==expect1&&total==4509577);
 std::cout<<"PASS partitions="<<total<<" without_ones="<<noones<<" with_ones="<<ones<<"\n";
}
