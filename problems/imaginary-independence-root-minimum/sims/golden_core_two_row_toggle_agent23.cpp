// Exact single surviving-edge toggle, two arbitrary full-core row replacements.
// g++ -O3 -std=c++17 family2.cpp -o family2
// ./family2 DELETION TYPE [PAIR_LO PAIR_HI], TYPE=0 exterior,1 cross,2 core.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using I=int64_t;using U=uint64_t;using M=unsigned;
struct R{I a=0,b=0,c=0,d=0;R operator+(R x)const{return {a+x.a,b+x.b,c+x.c,d+x.d};}R operator-(R x)const{return {a-x.a,b-x.b,c-x.c,d-x.d};}R&operator+=(R x){return *this=*this+x;}bool operator==(R x)const{return a==x.a&&b==x.b&&c==x.c&&d==x.d;}U key()const{return U(a)+(U(b)<<16)+(U(c)<<32)+(U(d)<<48);}array<I,4> arr()const{return {a,b,c,d};}};
R X(R x){return {-x.d,x.a,x.b-3*x.d,x.c};}R negdivX(R x){return {-x.b,3*x.a-x.c,-x.d,x.a};}
int pc(M m){return __builtin_popcount(m);}int ct(M m){return __builtin_ctz(m);}
const M A[27]={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
R B[27][27];
struct Base{vector<int> core,out;vector<M> col,adj;M defect=0,full;int s;
 Base(int del,int u,int v){for(int i=0;i<27;i++)if(i!=del&&i!=u&&i!=v)(i<14?core:out).push_back(i);s=out.size();full=(1u<<s)-1;col.resize(s);adj.resize(s);for(int i=0;i<s;i++){for(int j=0;j<(int)core.size();j++)if(A[out[i]]>>core[j]&1)col[i]|=1u<<j;for(int j=0;j<s;j++)if(A[out[i]]>>out[j]&1)adj[i]|=1u<<j;}}
 void rec(M rem,M common,M mask,int k,vector<R>&p)const{int h=pc(common);p[mask]=B[h][k];if(defect&&(common&defect)==defect)p[mask]=p[mask]-B[h-2][k+2];while(rem){int j=ct(rem);rem&=rem-1;rec(rem&adj[j],common&col[j],mask|(1u<<j),k+1,p);}}
 vector<R> palette()const{vector<R>p(1u<<s);rec(full,(1u<<core.size())-1,0,0,p);for(int j=0;j<s;j++)for(M z=0;z<=full;z++)if(z>>j&1)p[z]+=p[z^(1u<<j)];return p;}
 void witness(M m,M n,int u,int v)const{vector<int> lab=core;lab.insert(lab.end(),out.begin(),out.end());lab.push_back(u);lab.push_back(v);vector<M> a(26);int c=core.size();auto add=[&](int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;};for(int i=0;i<c;i++)for(int j=i+1;j<c;j++)if(defect!=((1u<<i)|(1u<<j)))add(i,j);for(int i=0;i<s;i++){for(int j=0;j<c;j++)if(col[i]>>j&1)add(j,c+i);for(int j=i+1;j<s;j++)if(adj[i]>>j&1)add(c+i,c+j);if(m>>i&1)add(c+i,24);if(n>>i&1)add(c+i,25);}for(int i=0;i<c;i++){add(i,24);add(i,25);}add(24,25);cout<<"WITNESS [";for(int i=0;i<26;i++)cout<<(i?",":"")<<a[i];cout<<"]\n";}
};
struct Bounds{array<I,4> lo,hi;};
I dot(R x,const array<I,4>&w){return x.a*w[0]+x.b*w[1]+x.c*w[2]+x.d*w[3];}
bool repair(const Base&g,int u,int v,U&queries,U&globalReject){auto p=g.palette();R T=negdivX(p[g.full]);const array<I,4> dirs[]={{1000,0,-382,0},{0,1000,0,-382},{1000,1000,-382,-382},{1000,-1000,-382,382},{1000,0,-2618,0},{0,1000,0,-2618},{1000,1000,-2618,-2618},{1000,-1000,-2618,2618}};for(auto&w:dirs){I lo=INT64_MAX,hi=INT64_MIN,lx=lo,hx=hi;for(R z:p){I x=dot(z,w),y=dot(X(z),w);lo=min(lo,x);hi=max(hi,x);lx=min(lx,y);hx=max(hx,y);}I t=dot(T,w);if(t<2*lo+lx||t>2*hi+hx){globalReject++;return false;}}
 vector<Bounds>b(p.size());for(M m=0;m<=g.full;m++)b[m].lo=b[m].hi=p[m].arr();for(int j=0;j<g.s;j++)for(M m=0;m<=g.full;m++)if(!(m>>j&1))for(int k=0;k<4;k++){b[m].lo[k]=min(b[m].lo[k],b[m|(1u<<j)].lo[k]);b[m].hi[k]=max(b[m].hi[k],b[m|(1u<<j)].hi[k]);}
 struct E{U key=0;int first=-1;};int cap=4*(1u<<g.s);vector<E> tab(cap);vector<int> next(p.size(),-1);auto hash=[&](U k){k^=k>>33;k*=0xff51afd7ed558ccdULL;k^=k>>33;return int(k&(cap-1));};for(M m=0;m<=g.full;m++){U key=p[m].key();int pos=hash(key);while(tab[pos].first!=-1&&tab[pos].key!=key)pos=(pos+1)&(cap-1);next[m]=tab[pos].first;tab[pos]={key,(int)m};}
 for(M J=0;J<=g.full;J++){R t=T-X(p[J]);auto a=t.arr();bool ok=true;for(int k=0;k<4;k++)if(a[k]<2*b[J].lo[k]||a[k]>2*b[J].hi[k]){ok=false;break;}if(!ok)continue;M C=g.full^J;for(M S=C;;S=(S-1)&C){M m=J|S;R want=t-p[m];a=want.arr();ok=true;for(int k=0;k<4;k++)if(a[k]<b[J].lo[k]||a[k]>b[J].hi[k]){ok=false;break;}if(ok){queries++;U key=want.key();int pos=hash(key);while(tab[pos].first!=-1&&tab[pos].key!=key)pos=(pos+1)&(cap-1);for(int n=tab[pos].first;n>=0;n=next[n])if((M(n)&m)==J&&p[n]==want){assert(p[m]+p[n]+X(p[J])==T);g.witness(m,n,u,v);return true;}}if(!S)break;}}
 return false;
}
int main(int argc,char**argv){assert(argc>=3);int del=atoi(argv[1]),type=atoi(argv[2]),lo=argc>3?atoi(argv[3]):0,hi=argc>4?atoi(argv[4]):1000;assert(0<=del&&del<27&&0<=type&&type<=2);for(int i=0;i<27;i++)assert(!(A[i]>>i&1));for(int i=0;i<27;i++)for(int j=0;j<27;j++)assert(((A[i]>>j)&1)==((A[j]>>i)&1));for(int i=0;i<14;i++)for(int j=i+1;j<14;j++)assert(A[i]>>j&1);B[0][0]={1,0,0,0};for(int j=1;j<27;j++)B[0][j]=X(B[0][j-1]);for(int i=1;i<27;i++)for(int j=0;j+i<27;j++)B[i][j]=B[i-1][j]+X(B[i-1][j]);U tests=0,queries=0,rejected=0;int pair=0;
 for(int u=0;u<14;u++)if(u!=del)for(int v=u+1;v<14;v++)if(v!=del){int id=pair++;if(id<lo||id>=hi)continue;Base g(del,u,v);int c=g.core.size(),s=g.s;auto run=[&](){tests++;if(repair(g,u,v,queries,rejected)){cout<<"FOUND del="<<del<<" type="<<type<<" pair="<<id<<" tests="<<tests<<"\n";exit(1);}};if(type==0){for(int i=0;i<s;i++)for(int j=i+1;j<s;j++){g.adj[i]^=1u<<j;g.adj[j]^=1u<<i;run();g.adj[i]^=1u<<j;g.adj[j]^=1u<<i;}}else if(type==1){for(int i=0;i<s;i++)for(int j=0;j<c;j++){g.col[i]^=1u<<j;run();g.col[i]^=1u<<j;}}else{for(int i=0;i<c;i++)for(int j=i+1;j<c;j++){g.defect=(1u<<i)|(1u<<j);run();g.defect=0;}}}
 cout<<"PASS del="<<del<<" type="<<type<<" pair_lo="<<lo<<" pair_hi="<<min(hi,pair)<<" tests="<<tests<<" queries="<<queries<<" global_reject="<<rejected<<"\n";
}
