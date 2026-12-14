#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
struct DSU { int p[13]; DSU(){for(int i=0;i<13;++i)p[i]=i;} int root(int i){while(i!=p[i])i=p[i];return i;} void join(int i,int j){i=root(i);j=root(j);if(i!=j)p[j]=i;} };
int m, N; int word[12], occ[4][3], ct[4]; long long words,configs,good,goodJ; map<string,long long> profile; set<string> reps;
// Rank of a set of small column vectors.
int rank2(const vector<int>& a){int b[13]={},r=0;for(int x:a){for(int i=12;i>=0&&x;--i)if(x>>i&1){if(b[i])x^=b[i];else{b[i]=x;++r;break;}}}return r;}
void run(){++words; for(int db=0;db<(1<<(3*m));++db){DSU d; int ends[4][3][2]; for(int i=0;i<m;i++)for(int l=0;l<3;l++){int a=occ[i][l], b=occ[i][(l+1)%3];int u=db>>(3*i+l)&1,v=db>>(3*i+(l+1)%3)&1;ends[i][l][0]=a+u;ends[i][l][1]=b+1-v;d.join(a+u,b+1-v);} int co[13],name[13];fill(name,name+13,-1);name[d.root(0)]=0;int C=1;for(int i=0;i<=N;i++){int r=d.root(i);if(name[r]<0)name[r]=C++;co[i]=name[r];}if(co[N]!=0||C!=m+3)continue;int z[4],h[4];bool ok=true;for(int i=0;i<m;i++){h[i]=0;for(int l=0;l<3;l++)h[i]|=1<<co[ends[i][l][0]];if(__builtin_popcount((unsigned)h[i])!=3){ok=false;break;}z[i]=h[i]>>1;}if(!ok)continue;++configs;int j=6-m;bool any=false;for(int J=0;J<(1<<(C-1));J++)if(__builtin_popcount((unsigned)J)==j){vector<int> cols;for(int i=0;i<m;i++)cols.push_back(z[i]);for(int i=0;i<C-1;i++)if(J>>i&1)cols.push_back(1<<i);if(rank2(cols)!=4)continue;bool units=true;for(int i=0;i<C-1;i++)if(!(J>>i&1)){cols.push_back(1<<i);if(rank2(cols)==4)units=false;cols.pop_back();}if(!units)continue;int t0=4-m;int unit=0;for(int i=0;i<m;i++)if((z[i]&~J)==0)unit|=1<<i;if(__builtin_popcount((unsigned)unit)!=t0)continue; // verify there exists all-label contraction, unit first, each unit 3-way
 vector<int> per;for(int i=0;i<m;i++)per.push_back(i);bool forest=false;do{DSU c;bool pass=true;for(int l=0;l<m;l++){int i=per[l];if(((unit>>i)&1)!=(l<t0)){pass=false;break;}int roots=0;for(int a=0;a<C;a++)if(h[i]>>a&1)roots|=1<<c.root(a);int cnt=__builtin_popcount((unsigned)roots);if(cnt<2||(l<t0&&cnt!=3)){pass=false;break;}int f=__builtin_ctz((unsigned)roots);for(int a=0;a<C;a++)if(roots>>a&1)c.join(f,a);}if(pass){forest=true;break;}}while(next_permutation(per.begin(),per.end()));if(!forest)continue;
 // A core-consecutive special triple cannot remain consecutive in the full order.
 // Regular blocks can only be inserted into the path or a J-cycle.
 bool insertable=true;
 for(int i=0;i<m;i++)if(occ[i][1]==occ[i][0]+1&&occ[i][2]==occ[i][1]+1){bool allowed=false;for(int l=1;l<3;l++){int cc=co[occ[i][l]];if(cc==0||(J>>(cc-1)&1))allowed=true;}if(!allowed)insertable=false;}
 if(!insertable)continue;
 any=true;++goodJ;string k;vector<int> w;for(int i=0;i<m;i++)w.push_back(__builtin_popcount((unsigned)(z[i]&~J)));sort(w.begin(),w.end());for(int x:w)k+=char('0'+x);profile[k]++;
 // print compact canonical word, diagonals, components of all gaps and cycle unit mask
 cout<<m<<" ";for(int i=0;i<N;i++)cout<<char('A'+word[i]);cout<<" "<<db<<" "<<J<<" ";for(int i=0;i<=N;i++)cout<<co[i];cout<<" ";for(int i=0;i<m;i++)cout<<h[i]<<",";cout<<"\n";
 }if(any)++good;}}
void gen(int p,int used){if(p==N){run();return;}for(int i=0;i<=min(used,m-1);i++)if(ct[i]<3){word[p]=i;occ[i][ct[i]++]=p;gen(p+1,max(used,i+1));--ct[i];}}
int main(){for(m=2;m<=4;m++){N=3*m;words=configs=good=goodJ=0;profile.clear();gen(0,0);cerr<<"m="<<m<<" words="<<words<<" triple-core="<<configs<<" good="<<good<<" marked="<<goodJ<<" profiles=";for(auto [k,v]:profile)cerr<<k<<":"<<v<<",";cerr<<"\n";}}
