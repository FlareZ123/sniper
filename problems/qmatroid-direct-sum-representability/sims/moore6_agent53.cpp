#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
#include <functional>
using namespace std;
constexpr unsigned Q=2048,M=2047;
unsigned ex[2*M],lg[Q],rt[31][Q],fro[Q],rrep[31];
unsigned mul(unsigned a,unsigned b){return a&&b?ex[lg[a]+lg[b]]:0;}
unsigned inv(unsigned a){assert(a);return ex[M-lg[a]];}
void init(unsigned s){unsigned x=1;fill(lg,lg+Q,M);for(unsigned i=0;i<M;i++){assert(x&&lg[x]==M);lg[x]=i;ex[i]=x;x<<=1;if(x&Q)x^=Q|5;}assert(x==1);copy(ex,ex+M,ex+M);for(unsigned i=1;i<Q;i++)fro[i]=ex[(lg[i]*(1u<<s))%M];bool seen[Q]={};seen[0]=seen[1]=true;unsigned k=0;for(unsigned i=2;i<Q;i++)if(!seen[i]){assert(k<31);rrep[k]=i;for(unsigned j=0;j<Q;j++)rt[k][j]=mul(i,j);++k;vector<unsigned> stack{i};seen[i]=true;while(!stack.empty()){unsigned x=stack.back();stack.pop_back();for(unsigned y:{x^1,inv(x),mul(x,x)})if(!seen[y]){seen[y]=true;stack.push_back(y);}}}assert(k==31);}
bool add(unsigned*p,unsigned x){while(x){unsigned i=31-__builtin_clz(x);if(!p[i]){p[i]=x;return true;}x^=p[i];}return false;}
using X=array<unsigned,6>;
uint64_t total=0,passed[64]={};unsigned ss;
// Every possible ratio up to simultaneous Frobenius and PGL2(2), for this graph domain.
bool check(const X&a){unsigned d[6][6]={};for(unsigned i=0;i<6;i++)for(unsigned j=i+1;j<6;j++)d[i][j]=d[j][i]=mul(a[i],fro[a[j]])^mul(fro[a[i]],a[j]);unsigned candidates=(1u<<31)-1;for(unsigned mask=1;mask<64;mask++){unsigned z[5],k=0,j=__builtin_ctz(mask);for(unsigned i=0;i<6;i++)if(i!=j){unsigned v=0;for(unsigned u=mask;u;u&=u-1)v^=d[__builtin_ctz(u)][i];z[k++]=v;}for(unsigned cs=candidates;cs;cs&=cs-1){unsigned r=__builtin_ctz(cs),p[11]={};bool ok=true;for(unsigned v:z)if(!add(p,v)||!add(p,rt[r][v])){ok=false;break;}if(!ok)candidates^=1u<<r;}if(!candidates)return false;passed[mask]+=__builtin_popcount(candidates);}cout<<"WITNESS s="<<ss<<" r="<<rrep[__builtin_ctz(candidates)]<<" total="<<total<<"\n";for(unsigned x:a)cout<<x<<","<<fro[x]<<"\n";return true;}
int main(int argc,char**argv){ss=argc>1?stoul(argv[1]):1;assert(ss>=1&&ss<=5);init(ss);unsigned first=argc>2?stoul(argv[2]):0,last=argc>3?stoul(argv[3]):126;unsigned idx=0;for(unsigned i=0;i<9;i++)for(unsigned j=i+1;j<9;j++)for(unsigned k=j+1;k<9;k++)for(unsigned l=k+1;l<9;l++,idx++){if(idx<first||idx>=last)continue;unsigned piv[4]={i,j,k,l},all=(1u<<i)|(1u<<j)|(1u<<k)|(1u<<l);vector<pair<unsigned,unsigned>> free;for(unsigned row=0;row<4;row++)for(unsigned b=0;b<piv[row];b++)if(!(all>>b&1))free.push_back({row+2,b+2});X a{1,2,1u<<(i+2),1u<<(j+2),1u<<(k+2),1u<<(l+2)};for(unsigned t=0;t<(1u<<free.size());t++){if(t){auto [row,b]=free[__builtin_ctz(t)];a[row]^=1u<<b;} // Gray-code enumeration
++total;if(check(a))return 0;}}cout<<"DONE s="<<ss<<" pivots="<<first<<":"<<last<<" total="<<total<<"\n";for(unsigned i=1;i<64;i++)if(passed[i])cout<<i<<":"<<passed[i]<<" ";cout<<"\n";}
