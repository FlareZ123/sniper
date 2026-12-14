// A58 exact macro-shape census. C++20. Usage ./shapes 15 > shapes15.txt
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;using U=uint32_t;using V=__uint128_t;using P=array<int,9>;using L=array<int,9>;
const int E[3][4][2]={{{1,3},{2,4},{5,7},{6,8}},{{1,7},{2,8},{3,5},{4,6}},{{1,7},{2,4},{3,5},{6,8}}};
const vector<pair<int,vector<int>>> specs={{0,{3,7}},{1,{5,7}},{2,{4,7}},{0,{3,6,7}},{1,{4,5,7}},{0,{2,3,7}},{2,{4,6,7}},{2,{3,4,7}},{0,{2,3,6,7}},{2,{3,4,6,7}}};
int macro[3][9],mask[3][16];vector<P> orders[3];vector<pair<int,int>> sub[3];
int rk(int* v,int n){int b[4]={},r=0;for(int i=0;i<n;i++){int x=v[i];while(x){int h=31-__builtin_clz((unsigned)x);if(b[h])x^=b[h];else{b[h]=x;r++;break;}}}return r;}
int code(P p){int x=0;for(int i:p)x=x*9+i;return x;}
void prep(int t){for(int i=0;i<9;i++){macro[t][i]=0;for(int j=0;j<4;j++)if(E[t][j][0]<=i&&i<E[t][j][1])macro[t][i]|=1<<j;}set<int> S;for(int l=0;l<16;l++){int x=0;for(int i=0;i<9;i++)if(__builtin_parity((unsigned)(macro[t][i]&l)))x|=1<<i;mask[t][l]=x;S.insert(x);}P p{0,1,2,3,4,5,6,7,8};vector<P> q{p};unordered_set<int> seen{code(p)};for(size_t h=0;h<q.size();h++){p=q[h];for(int a=0;a<9;a++){int v=0;for(int b=a+1;b<=9;b++){v|=1<<p[b-1];if(!S.count(v))continue;for(int j=0;j<=9;j++){P r=p;if(j<a)rotate(r.begin()+j,r.begin()+a,r.begin()+b);else if(j>b)rotate(r.begin()+a,r.begin()+b,r.begin()+j);else rotate(r.begin()+a,r.begin()+j,r.begin()+b);if(seen.insert(code(r)).second)q.push_back(r);}P r=p;reverse(r.begin()+a,r.begin()+b);if(seen.insert(code(r)).second)q.push_back(r);}}}
 // Global reversal represents the dual tournament, which has identical rho.
 orders[t]=q;for(P p:q){reverse(p.begin(),p.end());if(seen.insert(code(p)).second)orders[t].push_back(p);}
 set<pair<int,int>> s;for(int a=1;a<16;a++){s.insert({mask[t][a],1});for(int b=a+1;b<16;b++){int m=mask[t][a]|mask[t][b];s.insert({m,2});for(int c=b+1;c<16;c++){int v[]={a,b,c};if(rk(v,3)==3)s.insert({m|mask[t][c],3});}}}int m=0;for(int i=1;i<16;i++)m|=mask[t][i];s.insert({m,4});sub[t]=vector<pair<int,int>>(s.begin(),s.end());cerr<<"t="<<t<<" orders="<<orders[t].size()<<" sub="<<sub[t].size()<<"\n";}
V encode(int t,const L&len,const P&p){int bas[4]={},coef[4]={},r=0;V z=0;for(int i:p){if(!len[i])continue;int x=macro[t][i],a=0;while(x){int h=31-__builtin_clz((unsigned)x);if(bas[h]){x^=bas[h];a^=coef[h];}else{bas[h]=x;coef[h]=a^(1<<r);a=1<<r++;break;}}for(int j=0;j<len[i];j++)z=(z<<4)|a;}assert(r==4);return z;}
int quick(int t,const L& len){int v[9]={};int k=0;for(int i=0;i<9;i++)if(len[i])v[k++]=macro[t][i];if(rk(v,k)<4)return 1;for(auto [m,d]:sub[t]){int k=0;for(int i=0;i<9;i++)if(m>>i&1)k+=len[i];if(k<2*d)return 2;}return 0;}
set<pair<int,L>> raw;
void comp(int t,L&l,const vector<int>&fr,int i,int left){if(i==(int)fr.size()-1){l[fr[i]]=left;raw.insert({t,l});return;}for(int k=0;k<=left;k++){l[fr[i]]=k;comp(t,l,fr,i+1,left-k);}}
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):15;assert(n>=4&&n<=17);for(int t=0;t<3;t++)prep(t);for(auto [t,sp]:specs){L l{};for(int i:sp)l[i]=1;vector<int>fr;for(int i=0;i<9;i++)if(!l[i])fr.push_back(i);comp(t,l,fr,0,n-sp.size());}cerr<<"raw="<<raw.size()<<"\n";map<V,pair<int,L>> shapes;int bad[3]={};long long count=0;for(auto [t,l]:raw){int b=quick(t,l);if(b){bad[b]++;continue;}bad[0]++;V key=~V(0);for(P p:orders[t])key=min(key,encode(t,l,p));if(!shapes.count(key))shapes[key]={t,l};if(++count%5000==0)cerr<<"eligible processed="<<count<<" unique="<<shapes.size()<<"\n";}cerr<<"quick pass="<<bad[0]<<" rank="<<bad[1]<<" density="<<bad[2]<<" unique="<<shapes.size()<<"\n";int idx=0;for(auto [key,tl]:shapes){auto [t,l]=tl;cout<<idx++<<" "<<t<<" ";for(int a:l)cout<<a<<",";cout<<" ";for(int i=n-1;i>=0;i--)cout<<"0123456789abcdef"[(key>>(4*i))&15];cout<<"\n";}}
