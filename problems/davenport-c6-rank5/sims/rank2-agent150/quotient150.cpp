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
using U=uint32_t;using L=long long;constexpr int N=15;constexpr U VAR=(1u<<N)-1, RHS=1u<<N;
struct Row{U a=0,b=0;void set(int j,int x){assert(!(a>>j&1)&&!(b>>j&1));if(x==1)a|=1u<<j;if(x==2)b|=1u<<j;}int at(int j)const{return (a>>j&1)?1:(b>>j&1)?2:0;}void neg(){swap(a,b);}void add(Row r){U c=(a&~(r.a|r.b))|(~(a|b)&r.a)|(b&r.b),d=(b&~(r.a|r.b))|(~(a|b)&r.b)|(a&r.a);a=c;b=d;}void sub(Row r){r.neg();add(r);}};
struct Basis{array<Row,N> rows{};U used=0;int rank=0;Row reduce(Row r)const{U s=(r.a|r.b)&VAR;while(s){int j=__builtin_ctz(s);if(used>>j&1){if(r.a>>j&1)r.sub(rows[j]);else r.add(rows[j]);}s=(r.a|r.b)&VAR&~((1u<<(j+1))-1);}return r;}bool insert(Row r){r=reduce(r);U s=(r.a|r.b)&VAR;if(!s)return !(r.a|r.b);int j=__builtin_ctz(s);if(r.b>>j&1)r.neg();rows[j]=r;used|=1u<<j;rank++;return true;}};
vector<Row> rr; vector<U> masks; L nodes=0,leaves=0,sols=0,eqcount=0; int profile; ofstream outfile;
using V=array<int,N>;
void expand(const Basis& b,int j,V a,vector<V>&out){if(j<0){out.push_back(a);return;}if(b.used>>j&1){Row r=b.rows[j];int v=r.at(N);for(int k=j+1;k<N;k++)v-=r.at(k)*a[k];a[j]=(v%3+3)%3;expand(b,j-1,a,out);}else for(int v=0;v<3;v++){a[j]=v;expand(b,j-1,a,out);}}
int classify(Row r){return ((r.a|r.b)&VAR)?0:((r.a|r.b)?-1:1);}
// Disjoint branches: lhs=2, or lhs=0/1 and rhs=2. Thus each ordered assignment occurs exactly once.
void rank2(Basis a,Basis b){nodes++;while(true){int chosen=-1,best=-1;bool forced=false;for(int i=0;i<(int)rr.size();i++){Row r=a.reduce(rr[i]),s=b.reduce(rr[i]);int p=classify(r),q=classify(s);if(p==1||q==1)continue;if(p==-1&&q==-1)return;if(p==-1||q==-1){if(p==-1){if(!b.insert(s))return;}else if(!a.insert(r))return;forced=true;break;}int score=32-__builtin_popcount((r.a|r.b)&VAR)-__builtin_popcount((s.a|s.b)&VAR);if(score>best)best=score,chosen=i;}if(forced)continue;if(chosen<0){leaves++;vector<V> va,vb;expand(a,N-1,{},va);expand(b,N-1,{},vb);for(auto& x:va)for(auto&y:vb)if(x<=y){sols++;eqcount+=(x==y);outfile<<profile<<' ';for(int d:x)outfile<<d;outfile<<' ';for(int d:y)outfile<<d;outfile<<'\n';}return;}Basis aa=a;if(aa.insert(rr[chosen]))rank2(aa,b);Basis bb=b;if(bb.insert(rr[chosen]))for(int t=0;t<2;t++){Basis aaa=a;Row z=rr[chosen];z.a&=VAR;z.b&=VAR;z.set(N,t);if(aaa.insert(z))rank2(aaa,bb);}return;}}
int bp[4][2]={{0,1},{2,2},{0,2},{1,1}};
int main(int argc,char**argv){assert(argc==3);ifstream in(argv[1]);outfile.open(argv[2]);int g,h,j,u,p,q,r;string dummy;int n=0,s2=0;L total=0;while(in>>g>>h>>j>>u>>p>>q>>r){getline(in,dummy);int t[N]={3,5,7,8,10,12,14,16,17,g,g,h,h,j,j},bet[N]={1,1,1,1,1,1,1,u,(4-u)%3,bp[p][0],bp[p][1],bp[q][0],bp[q][1],bp[r][0],bp[r][1]};rr.clear();for(U m=1;m<(1u<<(N-1));m++){int x=0,b=0;for(int i=0;i<N;i++)if(m>>i&1)x^=t[i],b+=bet[i];if(!x&&!(b%3))rr.push_back({m,RHS});}sort(rr.begin(),rr.end(),[](Row a,Row b){return __builtin_popcount(a.a)<__builtin_popcount(b.a);});Basis c;Row anchor;anchor.set(0,1);assert(c.insert(anchor));assert(c.insert({VAR|RHS,0}));nodes=leaves=sols=eqcount=0;profile=++n;rank2(c,c);s2+=sols>0;total+=sols;cerr<<"profile "<<n<<" masks "<<rr.size()<<" assignments "<<sols<<" eqcount "<<eqcount<<" leaves "<<leaves<<" nodes "<<nodes<<endl;}
cerr<<"profiles "<<n<<" feasible "<<s2<<" assignments "<<total<<endl;assert(n==31&&s2==21&&total==11200);}
