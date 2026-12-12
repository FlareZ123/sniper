#include <algorithm>
#include <iostream>
#include <numeric>
#include <vector>
#include <cstdint>
using namespace std;
using U=uint64_t;
using V=vector<U>;
void shor(V &x,const V& y,int s){int q=s/64,r=s%64;for(int i=0;i<(int)y.size();++i){int j=i+q;if(j<(int)x.size())x[j]|=y[i]<<r;if(r&&j+1<(int)x.size())x[j+1]|=y[i]>>(64-r);}}
V gap(const V&x,int d,int n){V z((d+63)/64);int p=0;for(int i=0;i<(int)x.size();++i){U w=x[i];while(w){int s=64*i+__builtin_ctzll(w);w&=w-1;if(s>n)break;if(s>p){int g=s-p-1;z[g/64]|=1ull<<(g%64);p=s;}}}return z;}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):100;int mx=0;long long cnt=0;for(int d=3;d<=N;++d){for(int a=1;a<d;++a)for(int b=a+1;b<d;++b){if(a+b>d||gcd(d,gcd(a,b))>1)continue;++cnt;V x(1,1);int R=0;for(int k=1;;++k){V y((k*d+64)/64),t(y.size());shor(t,x,0);shor(t,x,d);y=t;shor(y,x,a);shor(y,x,b);if(y==t){R=k-1;break;}x=move(y);}V last;int late=0;for(int m=0;m<R;++m){V g=gap(x,d,(R+m)*d);if(m&&g!=last)late=m;last=move(g);V y(((R+m+1)*d+64)/64);shor(y,x,0);shor(y,x,d);x=move(y);}if(late>mx){mx=late;cout<<"record "<<d<<" "<<a<<" "<<b<<" R="<<R<<" delay="<<late<<"\n";}}if(d%20==0)cerr<<"d="<<d<<" tested="<<cnt<<" max="<<mx<<"\n";}cout<<"done "<<cnt<<" max="<<mx<<"\n";}
