// Standalone finite regression for the analytic split-sentinel theorem.
// This is not a premise of the proof. All tests are literal vertex subsets.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
int pc(Mask x){return __builtin_popcount(x);}
using Matrix=vector<Mask>;
Matrix trans(const Matrix& a,int c){Matrix b(c);for(int i=0;i<(int)a.size();i++)for(int j=0;j<c;j++)if(a[i]>>j&1)b[j]|=1u<<i;return b;}
vector<char> peels(const Matrix& a,int c){vector<char> p(1u<<c);p[0]=1;for(Mask s=1;s<p.size();s++)for(auto r:a){Mask q=r&s;if(pc(q)==1&&p[s^q]){p[s]=1;break;}}return p;}
int prank(const vector<char>& p){int u=0;for(Mask s=0;s<p.size();s++)if(p[s])u=max(u,pc(s));return u;}
Matrix split(const Matrix& a,int c){int r=a.size();Matrix g(c+r);Mask all=(1u<<c)-1;for(int j=0;j<c;j++)g[j]=all^(1u<<j);for(int i=0;i<r;i++){g[c+i]=a[i];for(int j=0;j<c;j++)if(a[i]>>j&1)g[j]|=1u<<(c+i);}return g;}
vector<char> literal(const Matrix& g,bool ordinary){vector<char> p(1u<<g.size());p[0]=1;for(Mask s=1;s<p.size();s++)for(int v=0;v<(int)g.size();v++){if(ordinary&&(s>>v&1))continue;Mask q=g[v]&s;if(pc(q)==1&&p[s^q]){p[s]=1;break;}}return p;}
int main(){uint64_t cases=0,sets=0,opt=0,exceptional=0,zfcases=0,zfsets=0,sentinelcases=0,sentinelsets=0,sentinelopt=0;for(int r=1;r<=4;r++)for(int c=1;c<=4;c++)for(Mask bits=0;bits<(1u<<(r*c));bits++){
 Matrix a(r);Mask full=(1u<<c)-1,covered=0;bool nz=true;for(int i=0;i<r;i++){a[i]=(bits>>(i*c))&full;covered|=a[i];if(!a[i])nz=false;}if(covered!=full||!nz)continue;
 auto p=peels(a,c),q=peels(trans(a,c),r);int u=prank(p);assert(prank(q)==u);auto total=literal(split(a,c),false);assert(prank(total)==2*u);cases++;sets+=total.size();
 for(Mask s=0;s<total.size();s++)if(pc(s)==2*u){Mask x=s&full,y=s>>c;bool product=p[x]&&q[y]&&pc(x)==u&&pc(y)==u;if(product)assert(total[s]);if(total[s]){opt++;if(!product){exceptional++;assert(pc(x)==u+1&&pc(y)==u-1&&q[y]);bool witness=false;for(int j=0;j<c;j++)if(x>>j&1){bool un=true;for(int i=0;i<r;i++)if((y>>i&1)&&(a[i]>>j&1))un=false;if(un&&p[x^(1u<<j)])for(int k=0;k<c;k++)if(k!=j&&(x>>k&1)&&p[x^(1u<<k)])witness=true;}assert(witness);}}}
 if(r<=3&&c<=3){Matrix dup;for(auto v:a){dup.push_back(v);dup.push_back(v);}auto rd=peels(trans(dup,c),dup.size());auto force=literal(split(dup,c),true);assert(prank(force)==2*u);zfcases++;zfsets+=force.size();for(Mask s=0;s<force.size();s++)assert(bool(force[s])==bool(p[s&full]&&rd[s>>c]));
 Matrix aug=a;aug.push_back(full|(1u<<c));aug.push_back(full|(1u<<(c+1)));Matrix ad;for(auto v:aug){ad.push_back(v);ad.push_back(v);}int cc=c+2;Mask ff=(1u<<cc)-1;auto ap=peels(aug,cc),aq=peels(trans(ad,cc),ad.size());assert(prank(ap)==u+2&&prank(aq)==u+2);auto g=split(ad,cc);auto at=literal(g,false),af=literal(g,true);assert(prank(at)==2*(u+2)&&prank(af)==2*(u+2));sentinelcases++;sentinelsets+=at.size();for(Mask s=0;s<at.size();s++){Mask x=s&ff,y=s>>cc;assert(bool(af[s])==bool(ap[x]&&aq[y]));if(pc(s)==2*(u+2)){assert(at[s]==af[s]);if(at[s]){sentinelopt++;assert((x&(~full))==(ff^full));}}}
 }
 }
 cout<<"PASS "<<cases<<" nonzero matrices through 4x4; "<<sets<<" literal total subsets; "<<opt<<" optimum supports, "<<exceptional<<" exceptional.\n";
 cout<<"PASS "<<zfcases<<" row-doubled matrices; "<<zfsets<<" exact ordinary-white subset comparisons.\n";
 cout<<"PASS "<<sentinelcases<<" sentinel-augmented row-doubled matrices; "<<sentinelsets<<" literal total/ordinary comparisons; "<<sentinelopt<<" common optimum supports.\n";
}
