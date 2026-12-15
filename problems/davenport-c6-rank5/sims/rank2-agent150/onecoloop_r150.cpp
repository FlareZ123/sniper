#include <array>
#include <vector>
#include <map>
#include <set>
#include <iostream>
#include <fstream>
#include <cassert>
#include <algorithm>
#include <cstdint>
using namespace std;
using U=uint32_t;using L=long long;constexpr int N=17;constexpr U VAR=(1u<<N)-1, RHS=1u<<N;
struct Row{U a=0,b=0;void set(int j,int x){assert(!(a>>j&1)&&!(b>>j&1));if(x==1)a|=1u<<j;if(x==2)b|=1u<<j;}int at(int j)const{return (a>>j&1)?1:(b>>j&1)?2:0;}void neg(){swap(a,b);}void add(Row r){U c=(a&~(r.a|r.b))|(~(a|b)&r.a)|(b&r.b),d=(b&~(r.a|r.b))|(~(a|b)&r.b)|(a&r.a);a=c;b=d;}void sub(Row r){r.neg();add(r);}};
struct Basis{array<Row,N> rows{};U used=0;int rank=0;Row reduce(Row r)const{U s=(r.a|r.b)&VAR;while(s){int j=__builtin_ctz(s);if(used>>j&1){if(r.a>>j&1)r.sub(rows[j]);else r.add(rows[j]);}s=(r.a|r.b)&VAR&~((1u<<(j+1))-1);}return r;}bool insert(Row r){r=reduce(r);U s=(r.a|r.b)&VAR;if(!s)return !(r.a|r.b);int j=__builtin_ctz(s);if(r.b>>j&1)r.neg();rows[j]=r;used|=1u<<j;rank++;return true;}};
vector<Row> rr; L nodes=0,sols=0; using V=array<int,N>; ofstream out; int caseid;
void expand(const Basis& b,int j,V a){if(j<0){sols++;out<<caseid<<' ';for(int x:a)out<<x;out<<'\n';return;}if(b.used>>j&1){Row r=b.rows[j];int v=r.at(N);for(int k=j+1;k<N;k++)v-=r.at(k)*a[k];a[j]=(v%3+3)%3;expand(b,j-1,a);}else for(int v=0;v<3;v++){a[j]=v;expand(b,j-1,a);}}
void solve(Basis a){nodes++;int chosen=-1,best=-1;for(int i=0;i<(int)rr.size();i++){Row r=a.reduce(rr[i]);U s=(r.a|r.b)&VAR;if(!s){if(!(r.a|r.b))return;continue;}int score=N-__builtin_popcount(s);if(score>best)best=score,chosen=i;}if(chosen<0){expand(a,N-1,{});return;}for(int t=0;t<2;t++){Basis b=a;Row z=rr[chosen];z.a&=VAR;z.b&=VAR;z.set(N,t);if(b.insert(z))solve(b);}}
int bp[4][2]={{0,1},{2,2},{0,2},{1,1}};struct Profile{array<int,15> g,b;};
int main(int argc,char**argv){assert(argc==4);ifstream in(argv[1]);vector<Profile> profiles;int g,h,j,u,p,q,r;string dummy;while(in>>g>>h>>j>>u>>p>>q>>r){getline(in,dummy);profiles.push_back({{3,5,7,8,10,12,14,16,17,g,g,h,h,j,j},{1,1,1,1,1,1,1,u,(4-u)%3,bp[p][0],bp[p][1],bp[q][0],bp[q][1],bp[r][0],bp[r][1]}});}assert(profiles.size()==31);ifstream iq(argv[2]);out.open(argv[3]);int id,k,cg,cx,cy;string l,m,tag;int cases=0,live=0;L total=0;while(iq>>tag){if(tag!="CASE"){getline(iq,dummy);continue;}iq>>id>>l>>m>>k>>cg>>cx>>cy;cases++;caseid=cases;const auto& pr=profiles[id-1];if(k==5){swap(l,m);auto sw=[](int v){return 9*(v/9)+3*(v%3)+(v/3%3);};cx=sw(cx);cy=sw(cy);}array<int,N> t{},be{},a{},b{};for(int i=0;i<15;i++){t[i]=pr.g[i];be[i]=pr.b[i];a[i]=l[i]-'0';b[i]=m[i]-'0';}t[15]=t[16]=cg;be[15]=cx/9;be[16]=cy/9;a[15]=cx/3%3;a[16]=cy/3%3;b[15]=cx%3;b[16]=cy%3;
int a1=0;while(a1<N&&!b[a1])a1++;assert(a1<N&&a1!=0);assert(b[0]==0&&be[0]==1);Basis B;Row row;row.set(0,1);assert(B.insert(row));row={};row.set(a1,1);assert(B.insert(row));assert(B.insert({VAR|RHS,0}));rr.clear();for(U mask=1;mask<(1u<<(N-1));mask++){int x=0,bs=0,as=0,cs=0;for(int i=0;i<N;i++)if(mask>>i&1)x^=t[i],bs+=be[i],as+=a[i],cs+=b[i];if(!x&&!(bs%3)&&!(cs%3)){assert(as%3==2);rr.push_back({mask,RHS});}}sort(rr.begin(),rr.end(),[](Row a,Row b){return __builtin_popcount(a.a)<__builtin_popcount(b.a);});nodes=sols=0;solve(B);total+=sols;live+=sols>0;cout<<"case "<<cases<<" profile "<<id<<" masks "<<rr.size()<<" r assignments "<<sols<<" nodes "<<nodes<<'\n';}
cout<<"one-coloop cases "<<cases<<" surviving "<<live<<" assignments "<<total<<'\n';assert(cases==66&&total==12928);}
