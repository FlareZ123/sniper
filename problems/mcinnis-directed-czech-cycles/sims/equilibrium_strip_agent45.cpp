// Exact independent vertex rank census for q=2, h=7, low ratio.
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using V=array<int,7>;
int rank101(vector<V> a){int r=0; for(int j=0;j<7 && r<(int)a.size();j++){int i=r;while(i<(int)a.size()&&!a[i][j])i++;if(i==(int)a.size())continue;swap(a[i],a[r]);for(i=r+1;i<(int)a.size();i++)if(a[i][j]){int u=a[i][j],v=a[r][j];for(int c=j;c<7;c++)a[i][c]=(a[i][c]*v-a[r][c]*u+101*101)%101;}r++;}return r;}
long long tested,good;V w;
void check(int d){tested++;vector<V> rows;int s[128]={0};for(int m=1;m<128;m++){int j=__builtin_ctz(m);s[m]=s[m&(m-1)]+w[j];if(s[m]==d){V v{};for(int c=0;c<7;c++)v[c]=(m>>c)&1;rows.push_back(v);}}if(rows.size()>=7&&rank101(rows)==7){good++;cout<<"  ";for(int a:w)cout<<a<<",";cout<<" patterns="<<rows.size()<<"\n"; if(d>=17){assert(d==17); assert((w==V{2,3,4,5,6,7,8}));assert(rows.size()==7);}}}
void rec(int i,int lo,int rem,int d){if(i==7){if(!rem)check(d);return;}for(int x=lo;x<=d&&x*(7-i)<=rem;x++){if(rem-x>(6-i)*d)continue;w[i]=x;rec(i+1,x,rem-x,d);}}
int main(){const long long expected[]={1198,1597,2102,2732,3513,4468,5633,7037,8722,10728,13106,15903,19184,23005,27442,32566};for(int d=15;d<=32;d++){tested=good=0;cout<<"d="<<d<<"\n";rec(0,1,2*d+1,d);cout<<"tested="<<tested<<" good="<<good<<"\n";if(d>=17){assert(tested==expected[d-17]);assert(good==(d==17?1:0));}}}
