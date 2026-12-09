#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;using U=uint64_t;
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&8)a^=11;}return c;}
int tr(int a){return a^mul(a,a)^mul(mul(a,a),mul(a,a));}
int alpha[7]; U modrow[2][32768][3];
U constrow(int v){U x=0;for(int i=0;i<7;i++)x|=U(v)<<(5*i);return x;}
int add(U *b,U v){while(v){int j=63-__builtin_clzll(v);if(!b[j]){b[j]=v;return 1;}v^=b[j];}return 0;}
int rk(const U *x,int n){U b[64]={};int r=0;for(int i=0;i<n;i++)r+=add(b,x[i]);return r;}
int fm(int v,int a){int r=0;for(int i=0;i<5;i++)r|=mul((v>>(3*i))&7,a)<<(3*i);return r;}
int encode(const char*s){int x=0;for(int i=0;i<5;i++)x|=(s[i]-'0')<<(3*i);return x;}
using Part=array<int,7>;Part norm(Part p){int m[3]={-1,-1,-1},n=0;for(int &x:p){if(m[x]<0)m[x]=n++;x=m[x];}return p;}
struct Mask{U a,b;};vector<Mask> parts;vector<U> projmask;
void init(){alpha[0]=1;for(int i=1;i<7;i++)alpha[i]=mul(alpha[i-1],2);assert(mul(alpha[6],2)==1);for(int t=0;t<2;t++)for(int x=0;x<32768;x++)for(int m=0;m<3;m++){U v=0;for(int j=0;j<7;j++)for(int k=0;k<5;k++){int a=(x>>(3*k))&7;int z=tr(mul(mul(a,1<<m),alpha[t?(7-j)%7:j]));assert(z<=1);v|=U(z)<<(5*j+k);}modrow[t][x][m]=v;}
for(int m=0;m<2187;m++){Part p;int x=m,c[3]={};for(int &j:p){j=x%3;x/=3;c[j]++;}if(*max_element(c,c+3)>3||p!=norm(p))continue;Part q=p;bool min=true;for(int i=1;i<7;i++){rotate(q.begin(),q.begin()+1,q.end());if(norm(q)<p){min=false;break;}}if(min){Mask z{};for(int i=0;i<7;i++){U w=31ULL<<(5*i);if(p[i]!=1)z.a|=w;if(p[i]!=0)z.b|=w;}parts.push_back(z);}}
for(int m=0;m<128;m++){if(__builtin_popcount(m)!=4)continue;int n=m;bool min=true;for(int i=0;i<6;i++){n=((n<<1)&127)|(n>>6);if(n<m)min=false;}if(min){U v=0;for(int i=0;i<7;i++)if(m>>i&1)v|=31ULL<<(5*i);projmask.push_back(v);}}assert(parts.size()==25&&projmask.size()==5);}
bool rationalfree(const vector<int>&r){U v[15];int j=0;for(int a:r)for(int m=0;m<3;m++)v[j++]=fm(a,1<<m)&0x6db6;return rk(v,j)==j;}
struct Mod{array<U,9> row{};}; vector<Mod> modules[4];long long raw[4]={};
void gen(int d){for(int p=0;p<32;p++){if(__builtin_popcount(p)!=d)continue;vector<int> piv;for(int i=0;i<5;i++)if(p>>i&1)piv.push_back(i);vector<pair<int,int>> free;for(int i=0;i<d;i++)for(int j=piv[i]+1;j<5;j++)if(!(p>>j&1))free.emplace_back(i,j);int N=1<<(3*free.size());for(int x=0;x<N;x++){vector<int>r(d);for(int i=0;i<d;i++)r[i]=1<<(3*piv[i]);int z=x;for(auto [i,j]:free){r[i]|=(z&7)<<(3*j);z>>=3;}raw[d]++;if(!rationalfree(r))continue;Mod m;for(int i=0;i<d;i++)for(int j=0;j<3;j++)m.row[3*i+j]=modrow[1][r[i]][j];modules[d].push_back(m);}}cerr<<"d="<<d<<" raw="<<raw[d]<<" rationalfree="<<modules[d].size()<<"\n";}
struct Test{int a,b,c;vector<int>A,B;};vector<Test> tests;
void mk(int a,int c,vector<int>A,vector<int>B){tests.push_back({a,(int)B.size(),c,A,B});}
void prepare(){vector<int>all={1,2,4,8,16};mk(5,3,all,{encode("12000")});mk(5,3,all,{encode("12400")});vector<pair<vector<int>,vector<vector<int>>>> reps={{{encode("10400"),encode("01200")},{{1,2},{1,8},{8,16}}},{{encode("12000"),encode("00120")},{{1,2},{1,4},{1,6},{1,8},{1,12},{1,16},{2,8},{2,9},{2,12},{2,16},{3,12},{3,13},{3,16},{6,11},{6,16}}},{{encode("12400"),encode("00012")},{{1,2},{1,8},{1,12},{1,16},{1,24},{8,16}}}};for(auto& [B,As]:reps){mk(5,2,all,B);for(auto A:As)mk(2,3,A,B);}}
int check(const U*r){U x[34];for(U m:projmask){for(int i=0;i<17;i++)x[i]=r[i]&m;if(rk(x,17)!=17)return -1;}for(auto p:parts){for(int i=0;i<17;i++){x[2*i]=r[i]&p.a;x[2*i+1]=r[i]&p.b;}if(rk(x,34)!=34)return -2;}return 0;}
int main(int argc,char**argv){init();gen(2);gen(3);assert(raw[2]==304265&&raw[3]==304265&&modules[2].size()==286440&&modules[3].size()==178560);prepare();int begin=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):tests.size();assert(tests.size()==29&&0<=begin&&begin<=end&&end<=(int)tests.size());long long totalp=0,totalc=0;for(int ti=begin;ti<end;ti++){auto t=tests[ti];assert(t.a+3*t.b+3*t.c==17);assert(rationalfree(t.B));U r[17];int j=0;for(int a:t.A)r[j++]=constrow(a);for(int b:t.B)for(int m=0;m<3;m++)r[j++]=modrow[0][b][m];long long p=0,c=0;for(auto &u:modules[t.c]){for(int i=0;i<3*t.c;i++)r[j+i]=u.row[i];int z=check(r);if(z==-1)p++;else if(z==-2)c++;else{cout<<"SUCCESS test="<<ti<<"\n";for(U v:r)cout<<hex<<v<<" ";cout<<"\n";return 1;}}totalp+=p;totalc+=c;cerr<<"test="<<ti<<" dims="<<t.a<<","<<t.b<<","<<t.c<<" projfail="<<p<<" colorfail="<<c<<" total="<<p+c<<"\n";}cout<<"NO SUCCESS ["<<begin<<","<<end<<") projfail="<<totalp<<" colorfail="<<totalc<<" total="<<totalp+totalc<<"\n";}
