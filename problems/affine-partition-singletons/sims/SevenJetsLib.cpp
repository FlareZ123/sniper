#define SEVEN_TRACE_LIB
#include "SevenTraceLib.cpp"
int aa(int d){return d==17?0:1;}int bb(int d){return d==17?1:d;}
int eval(const Jet&J,const Row&v,int d,int u,int der=0){int z=0;for(int i=0;i<VARS;i++){auto[j,h]=J.vars[i];int e=B-j;if(e<der)continue;int f=1;for(int q=0;q<der;q++)f=m(f*(e-q));z+=v[i]*pw[aa(d)][j-h]*pw[bb(d)][h]*pw[u][e-der]*f;}return m(z);}
struct Dir{array<int,B> pr,den;vector<pair<int,int>> groups;};
struct Ex{const Jet&J;vector<Row>C;int k;array<Dir,18> D;int r[18][B][8]={};vector<Small> bad[18];Ex(const Jet&J,vector<Row> C0):J(J),C(move(C0)),k(C.size()){assert(k<=7);for(int d=0;d<18;d++){auto&t=D[d];int cnt[17]={};for(int i=0;i<B;i++){t.pr[i]=m(aa(d)*x(J.s[i])+bb(d)*y(J.s[i]));cnt[t.pr[i]]++;}for(int i=0;i<B;i++){int f=1;for(int j=0;j<B;j++)if(i!=j)f=m(f*(t.pr[i]-t.pr[j]));t.den[i]=f;if(f)for(int c=0;c<k;c++)r[d][i][c]=m(-eval(J,C[c],d,t.pr[i])*iv[f]);}for(int u=0;u<17;u++)if(cnt[u]>1){t.groups.push_back({u,cnt[u]});for(int der=0;der<cnt[u]-1;der++){Small a(k);for(int c=0;c<k;c++)a[c]=eval(J,C[c],d,u,der);if(any_of(a.begin(),a.end(),[](int v){return v!=0;}))bad[d].push_back(a);}}}}
 int dot(const Small&a,const Small&v){int z=0;for(int c=0;c<k;c++)z+=a[c]*v[c];return m(z);}
 U allowed(const Small&v){U s=(1u<<18)-1;for(int d=0;d<18;d++)for(auto&a:bad[d])if(dot(a,v)){s&=~(1u<<d);break;}return s;}
 void slopes(const Small&v,int R[18][B]){for(int d=0;d<18;d++)for(int i=0;i<B;i++){int z=0;for(int c=0;c<k;c++)z+=r[d][i][c]*v[c];R[d][i]=m(z);}}
 // Return every 11-mask that could make the simple evaluations of W
 // into linear functions for each i. Keep maximal candidate masks.
 bool simpleBad(const Small&v,int R[18][B]){vector<U> opts={(1u<<18)-1};for(int i=0;i<B;i++){U coll=0;for(int d=0;d<18;d++)if(!D[d].den[i])coll|=1u<<d;vector<U> next;for(int d=0;d<18;d++)if(D[d].den[i])for(int e=d+1;e<18;e++)if(D[e].den[i]){int delta=iv[det(aa(d),bb(d),aa(e),bb(e))];int a=m((R[d][i]*bb(e)-R[e][i]*bb(d))*delta),b=m((aa(d)*R[e][i]-aa(e)*R[d][i])*delta);U ok=coll;for(int h=0;h<18;h++)if(D[h].den[i]&&m(aa(h)*a+bb(h)*b)==R[h][i])ok|=1u<<h;if(__builtin_popcount(ok)<11)continue;for(U s:opts){U t=s&ok;if(__builtin_popcount(t)>=11)next.push_back(t);}}if(next.empty())return false;sort(next.begin(),next.end());next.erase(unique(next.begin(),next.end()),next.end());opts.swap(next);}return !opts.empty();}
};
vector<Small> projective(int k){vector<Small> V;for(int i=0;i<k;i++){int n=1;for(int j=i+1;j<k;j++)n*=17;for(int a=0;a<n;a++){Small v(k);v[i]=1;int t=a;for(int j=i+1;j<k;j++){v[j]=t%17;t/=17;}V.push_back(v);}}return V;}

struct MaskData{U mask;array<int,11> d;int wt[11];};
vector<MaskData> maskdata;
int maskidx[1<<18];
void masksInit(){fill(begin(maskidx),end(maskidx),-1);for(U mask=0;mask<(1u<<18);mask++)if(__builtin_popcount(mask)==11){MaskData M;M.mask=mask;int k=0;for(int d=0;d<18;d++)if(mask>>d&1)M.d[k++]=d;int n=11-(M.d[10]==17);for(int i=0;i<n;i++){int v=1;for(int j=0;j<n;j++)if(i!=j)v=m(v*(M.d[i]-M.d[j]));assert(v);M.wt[i]=iv[v];}if(n<11)M.wt[10]=16;maskidx[mask]=maskdata.size();maskdata.push_back(M);}}
struct QuadData{const Ex&ex;int V[8][18][15]={};QuadData(const Ex&ex,int R[18][B]):ex(ex){for(int e=0;e<8;e++)for(int d=0;d<18;d++){int rhs=0;for(int i=0;i<B;i++){int w=pw[ex.D[d].pr[i]][e],v=R[d][i];V[e][d][2*i]=m(2*w*v*aa(d));V[e][d][2*i+1]=m(2*w*v*bb(d));rhs-=w*v*v;}V[e][d][14]=m(rhs);}}
 // Return whether the relaxed quadratic compatibility system is consistent.
 bool test(const MaskData&M,int &rank)const{int gid[11],n=14;for(int k=0;k<11;k++){gid[k]=n;n+=ex.D[M.d[k]].groups.size();}assert(n<=35);int A[36][37]={};int use[36]={};rank=0;int len=11-(M.d[10]==17);
 for(int e=0;e<8;e++)for(int h=0;h<8-e;h++){int row[37]={};for(int k=0;k<11;k++){int d=M.d[k],f=d==17?(h==8-e-1?16:0):m(M.wt[k]*pw[d][h]);if(!f)continue;for(int j=0;j<14;j++)row[j]+=f*V[e][d][j];row[n]+=f*V[e][d][14];int g=gid[k];for(auto [u,c]:ex.D[d].groups)row[g++]=m(f*pw[u][e]);}for(int j=0;j<=14;j++)row[j==14?n:j]=m(row[j==14?n:j]);
 for(int j=0;j<n;j++)if(row[j]){if(use[j]){int z=row[j];for(int c=j;c<=n;c++)row[c]=m(row[c]-z*A[j][c]);}else{int z=iv[row[j]];for(int c=j;c<=n;c++)A[j][c]=m(row[c]*z);use[j]=1;rank++;goto nextrow;}}if(row[n])return false;
 nextrow:;}
 return true;}
};
#ifndef SEVEN_JETS_LIB
#include <random>
#include <sstream>
int main(int argc,char**argv){init();masksInit();int mode=argc>1?atoi(argv[1]):0;int limit=argc>2?atoi(argv[2]):1000;vector<pair<int,S>> todo;
 if(mode==0){mt19937 gen(123456);for(int n=0;n<limit;n++){S s;for(int i=0;i<7;i++){int p;do{p=gen()%289;}while(find(s.begin(),s.begin()+i,p)!=s.begin()+i);s[i]=p;}sort(s.begin(),s.end());if(maxline(s)<7)todo.push_back({n,s});}}
 else{ifstream in("seventrace.txt");string l;while(getline(in,l)){if(l.rfind("EX ",0))continue;istringstream ss(l);string q;int idx,old,r;S s;ss>>q>>idx>>q>>old>>q>>r>>q;for(int&p:s)ss>>p;assert(ss&&r<21);if(r<17)continue;todo.push_back({idx,s});}if(limit>0&&limit<(int)todo.size())todo.resize(limit);}
 W shapesN=0,projN=0,allowN=0,masksN=0,simpleBadN=0,quadN=0,survN=0;W allowHist[19]={},kHist[8]={};double start=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,1) reduction(+:shapesN,projN,allowN,masksN,simpleBadN,quadN,survN,allowHist[:19],kHist[:8])
 for(auto pair:todo){auto [i,s]=pair;Jet j(s);j.reduce();Trace tr(j);auto C=tr.basis();if(C.empty())continue;shapesN++;Ex ex(j,move(C));kHist[ex.k]++;auto vs=projective(ex.k);W ns=0,sv=0;for(auto&v:vs){projN++;int R[18][B];ex.slopes(v,R);if(ex.simpleBad(v,R))ns++;U allow=ex.allowed(v);int a=__builtin_popcount(allow);allowHist[a]++;if(a>=11){allowN++;masksN+=binom(a,11);QuadData Q(ex,R);for(U mask=allow;mask;mask=(mask-1)&allow)if(__builtin_popcount(mask)==11){int r;quadN++;if(Q.test(maskdata[maskidx[mask]],r)){sv++;
 #pragma omp critical
 {cout<<"QUAD SURV "<<i<<" k "<<ex.k<<" mask "<<mask<<" rank "<<r<<" v";for(int c:v)cout<<" "<<c;cout<<" NEG";for(int p:s)cout<<" "<<p;cout<<endl;}}}}}simpleBadN+=ns;survN+=sv;if(ns){
 #pragma omp critical
 {cout<<"SIMPLE SURV "<<i<<" k "<<ex.k<<" num "<<ns<<" NEG";for(int p:s)cout<<" "<<p;cout<<endl;}}
 }
 cout<<"EX "<<shapesN<<" projective "<<projN<<" allowed "<<allowN<<" masks "<<masksN<<" simpleSurv "<<simpleBadN<<" quad "<<quadN<<" quadSurv "<<survN<<" sec "<<omp_get_wtime()-start<<"\n";for(int a=0;a<=18;a++)if(allowHist[a])cout<<"ALLOW "<<a<<" COUNT "<<allowHist[a]<<"\n";for(int k=1;k<8;k++)if(kHist[k])cout<<"K "<<k<<" COUNT "<<kHist[k]<<"\n";assert(quadN==masksN);if(mode==1&&limit==0)assert(shapesN==95829&&projN==145299&&allowN==5082&&masksN==16833652&&simpleBadN==0&&survN==62252);}
#endif
