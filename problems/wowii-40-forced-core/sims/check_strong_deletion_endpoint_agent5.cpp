#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using U=uint64_t;
int pc(int x){return __builtin_popcount((unsigned)x);}
struct C{int s,h,sp;vector<int> nb,cap,load,p;U count=0;
bool cert(){for(int Y=0;Y<(1<<h);++Y){int n=0;for(int a:nb)n+=pc(a&~Y)<=1;if(n>pc(Y))return false;}return true;}
int root(int v){while(p[v]!=v)v=p[v];return v;}
bool dfs(int i){if(i==s)return true;for(int a=0;a<h;++a)if((nb[i]>>a&1)&&load[a]<cap[a]){++load[a];for(int b=a+1;b<h;++b)if((nb[i]>>b&1)&&load[b]<cap[b]){int r=root(a),t=root(b);if(r==t)continue;p[r]=t;++load[b];if(dfs(i+1))return true;--load[b];p[r]=r;}--load[a];}return false;}
bool test(){cap.assign(h,2);if(sp>=0)cap[sp]=1;load.assign(h,0);p.resize(h);for(int i=0;i<h;++i)p[i]=i;return dfs(0);}
void print(){cout<<s<<"x"<<h<<" cap1="<<sp<<" nb=";for(int a:nb)cout<<a<<",";cout<<endl;}
};
int main(){for(auto [s,h]: vector<pair<int,int>>{{3,4},{3,5},{4,5},{4,6}}){U good=0,bad=0;for(U bits=0;bits<(U(1)<<(s*h));++bits){C c{s,h,-1};for(int i=0;i<s;++i)c.nb.push_back((bits>>(i*h))&((1<<h)-1));if(!c.cert())continue;++good;for(int sp=-1;sp<h;++sp){c.sp=sp;if(!c.test()){++bad;if(bad<=20)c.print();}}}cout<<"s="<<s<<" h="<<h<<" good="<<good<<" bad="<<bad<<endl;}mt19937_64 g(20261206);for(int s=5;s<=10;++s){int h=s+1;U good=0,bad=0;for(int z=0;z<100000;++z){C c{s,h,-1};int d=20+g()%71;for(int i=0;i<s;++i){int a=0;for(int j=0;j<h;++j)if(g()%100<d)a|=1<<j;c.nb.push_back(a);}if(!c.cert())continue;++good;c.sp=g()%(h+1)-1;if(!c.test()){++bad;c.print();if(bad>=10)break;}}cout<<"random s="<<s<<" good="<<good<<" bad="<<bad<<endl;}}
