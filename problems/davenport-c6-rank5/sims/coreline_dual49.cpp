#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <algorithm>
using namespace std;using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}int G[7]={3,5,7,8,10,12,14};
// GF(3) row, two bitplanes, 144 columns, unused columns identically zero.
constexpr int N=144;using B=bitset<N>;
struct Row{B a,b;void set(int j,int x){if(x==1)a[j]=1;if(x==2)b[j]=1;}int at(int j)const{return a[j]?1:b[j]?2:0;}bool zero()const{return a.none()&&b.none();}int pivot()const{for(int j=0;j<N;j++)if(a[j]||b[j])return j;return N;}void neg(){swap(a,b);}void plus(const Row&r){B c=(a&~(r.a|r.b))|(~(a|b)&r.a)|(b&r.b);B d=(b&~(r.a|r.b))|(~(a|b)&r.b)|(a&r.a);a=c;b=d;}void sub(const Row&r){Row s=r;s.neg();plus(s);}};
struct Basis{array<Row,N> rows{};array<bool,N> used{};void insert(Row r){while(!r.zero()){int j=r.pivot();if(!used[j]){if(r.at(j)==2)r.neg();rows[j]=r;used[j]=true;return;}if(r.at(j)==1)r.sub(rows[j]);else r.plus(rows[j]);}}bool contains(Row r)const{while(!r.zero()){int j=r.pivot();if(!used[j])return false;if(r.at(j)==1)r.sub(rows[j]);else r.plus(rows[j]);}return true;}};
int add(int x,int y){return (x%3+y%3)%3+3*((x/3+y/3)%3);}int neg(int x){return add(x,x);}int f(int s,int d){if(d==0)return (1-s*s+9)%3;if(d==1)return 2*s%3;return 2;}
struct P{array<array<Row,9>,16> rows;Row rhs[2];int nv=0;P(const char*pat){bool S[16][9]{};int Y=0;for(int m=0;m<128;m++){int g=0,z=0;for(int i=0;i<7;i++)if(m>>i&1){g^=G[i];z=add(z,1+3*(pat[i]-'0'));}S[g][neg(z)]=true;if(m==127)Y=neg(z);}for(int g=0;g<16;g++)for(int s=0;s<9;s++)if(S[g][s]){int k=nv++;for(int a=0;a<16;a++)for(int j=0;j<9;j++){int c=f(s%3,j%3)*f(s/3,j/3)%3;if(pc(a&g)%2)c=3-c;rows[a][j].set(k,c%3);}if(g==0&&s==0)rhs[0].set(k,1),rhs[1].set(k,1);if(g==1&&s==Y)rhs[0].set(k,1),rhs[1].set(k,2);}}
 bool cert(const vector<int>&types,int signs)const{int t=types.size();int caps[16];for(int a=0;a<16;a++){int d=100;for(int b=0;b<2;b++){int v=9-t+b+(b^(a&1));for(int i=0;i<t;i++){int g=types[i],r=(pc(a&(g&15))&1)^(b&(g>>4));v+=2*(r^((signs>>i)&1));}d=min(d,v);}caps[a]=d-7;}Basis B;for(int a=0;a<16;a++)for(int j=0;j<9;j++)if(j%3+j/3>caps[a])B.insert(rows[a][j]);return !B.contains(rhs[(9-t)&1]);}
};
int main(){const char* patterns[]={"0000001","0000011","0000012","0000111","0000112","0001111","0001112","0001122","0010120","0010121","0010122"};
 U want[]={0xffff0000,0xffff0000,0xffff0000,0xffff0000,0xffff0000,0xffff00a8,0xffff1500,0xffff0000,0xffff0482,0xffff0000,0xffff0000};
 vector<pair<int,int>> twowant[11];twowant[5]={{3,5},{3,7},{5,7}};twowant[6]={{8,10},{8,12},{10,12}};twowant[8]={{7,10}};
 U allowed=~0xaa55u;int pi=0;for(auto pat:patterns){P p(pat);assert(!p.cert({},0));U forbidden=0;for(int g=1;g<32;g++)if(allowed>>g&1)for(int s=0;s<2;s++)if(p.cert({g},s)){forbidden|=1u<<g;break;}printf("pat %s nv %d one %08x allowed %08x count %d\n",pat,p.nv,forbidden,allowed&~forbidden,pc(allowed&~forbidden));assert((allowed&~forbidden)==want[pi]);vector<pair<int,int>> two;for(int g=1;g<32;g++)if((allowed&~forbidden)>>g&1)for(int h=g;h<32;h++)if((allowed&~forbidden)>>h&1)for(int s=0;s<4;s++)if(p.cert({g,h},s)){two.emplace_back(g,h);break;}printf("two %zu:",two.size());for(auto [g,h]:two)printf(" %d,%d",g,h);puts("");assert(two==twowant[pi]);pi++;}
}
