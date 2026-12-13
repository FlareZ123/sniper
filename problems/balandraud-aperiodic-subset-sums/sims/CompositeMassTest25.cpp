#include "CompositeMass25.hpp"
#include <iostream>
#include <set>
#include <cstdint>
using namespace std;
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}
struct Group{int h,q,n;bool split;int add(int a,int b)const{
 if(!split)return (a+b)%n;
 return (a%h+b%h)%h+h*((a/h+b/h)%q);
 }int x(int i,int j)const{return split?i+h*j:i*q+j;}
 U tr(U X,int a)const{U Y=0;while(X){int b=__builtin_ctzll(X);X&=X-1;Y|=U(1)<<add(a,b);}return Y;}
 U sum(U X,U Y)const{U Z=0;while(Y){int b=__builtin_ctzll(Y);Y&=Y-1;Z|=tr(X,b);}return Z;}
 bool aper(U X)const{for(int i=1;i<n;++i)if(tr(X,i)==X)return false;return true;}
};
int main(){long long pairs=0,aper=0,strict=0,global=0;for(int h:{4,6,8,9})for(int q:{1,2})for(bool split:{false,true}){
 if(h*q>14)continue;
 Group G{h,q,h*q,split};U H=0;for(int i=0;i<h;++i)H|=U(1)<<G.x(i,0);
 vector<int>pr;for(int p=2;p<=h;++p)if(h%p==0){bool isp=true;for(int i=2;i*i<=p;++i)if(p%i==0)isp=false;if(isp)pr.push_back(p);}
 long long local=0,ls=0;for(U X=H;X;X=(X-1)&H){if(!G.aper(X))continue;int f0=pc(X);vector<mass25::Option>ops;for(int d=1;d<=h;++d)if(h%d==0)ops.push_back({d,d==1?f0:d==h?1:mass25::up(f0+1,d)});
  for(U Y=1;Y<(U(1)<<G.n);++Y){++pairs;U D=G.sum(X,Y);if(!G.aper(D))continue;++aper;++local;
   int z=0,f=h;for(int j=0;j<q;++j){U mask=0;for(int i=0;i<h;++i)mask|=U(1)<<G.x(i,j);int k=pc(D&mask);if(k){++z;f=min(f,k);}}
   int B=pc(Y),got=mass25::bound(h,f,z,B,ops,pr);if(got>pc(D)){cerr<<"FAIL "<<h<<' '<<q<<' '<<split<<' '<<X<<' '<<Y<<' '<<got<<' '<<pc(D)<<endl;return 1;}
   for(int zz=1;zz<=z;++zz){int lo=mass25::bound(h,f,zz,B,ops,pr);if(lo>pc(D)){cerr<<"FAIL lower z\n";return 1;}}
   if(got>max(f*z,B)){++strict;++ls;}
   if(got>max(f*z,B+f0-1))++global;
  }
 }
 cout<<h<<','<<q<<','<<split<<": "<<local<<" aperiodic, "<<ls<<" strict\n";
}cout<<"pairs="<<pairs<<" aperiodic="<<aper<<" strict="<<strict<<" beyond_global="<<global<<'\n';}
