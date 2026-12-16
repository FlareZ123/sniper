#define SIX_ALIGN_LIB
#include "SixAlign.cpp"
// Exact exceptional first-jet compatibility and simple-root propagation.
using Small=vector<int>;
struct Basis{int n,r=0;vector<Small> R;vector<int> used;Basis(int n):n(n),R(n,Small(n)),used(n){}bool add(Small v){for(int i=0;i<n;i++)if(v[i]){if(used[i]){int z=v[i];for(int j=i;j<n;j++)v[j]=m(v[j]-z*R[i][j]);}else{int z=iv[v[i]];for(int j=i;j<n;j++)v[j]=m(v[j]*z);R[i]=v;used[i]=1;r++;return true;}}return false;}};
vector<Row> complement(const Jet& J){Basis T(VARS);for(int i=0;i<B;i++){int C[B][B]={};C[0][0]=1;int n=0;for(int k=0;k<B;k++)if(k!=i){for(int r=n+1;r>=1;r--)for(int s=0;s<=r;s++)C[r][s]=m(C[r][s]-x(J.s[k])*C[r-1][s]-(s?y(J.s[k])*C[r-1][s-1]:0));n++;}for(int vel=0;vel<2;vel++){Row v{};for(int z=0;z<VARS;z++){auto[j,h]=J.vars[z];if(h>=vel&&h-vel<=j-1)v[z]=m(-C[j-1][h-vel]);}for(int r=0;r<J.rank;r++){int f=0;for(int z=0;z<VARS;z++)f+=J.J[r][z]*v[z];assert(m(f)==0);}assert(T.add(Small(v.begin(),v.end())));}}assert(T.r==2*B);vector<Row> C;for(auto v:J.ker)if(T.add(Small(v.begin(),v.end())))C.push_back(v);assert((int)C.size()==VARS-J.rank-2*B);return C;}
int aa(int d){return d==17?0:1;}int bb(int d){return d==17?1:d;}
int eval(const Jet&J,const Row&v,int d,int u,int der=0){int z=0;for(int i=0;i<VARS;i++){auto[j,h]=J.vars[i];int e=B-j;if(e<der)continue;int f=1;for(int q=0;q<der;q++)f=m(f*(e-q));z+=v[i]*pw[aa(d)][j-h]*pw[bb(d)][h]*pw[u][e-der]*f;}return m(z);}
struct Dir{array<int,B> pr,den;vector<pair<int,int>> groups;};
struct Ex{const Jet&J;vector<Row>C;int k;array<Dir,18> D;int r[18][B][5]={};vector<Small> bad[18];Ex(const Jet&J):J(J),C(complement(J)),k(C.size()){assert(k<=4);for(int d=0;d<18;d++){auto&t=D[d];int cnt[17]={};for(int i=0;i<B;i++){t.pr[i]=m(aa(d)*x(J.s[i])+bb(d)*y(J.s[i]));cnt[t.pr[i]]++;}for(int i=0;i<B;i++){int f=1;for(int j=0;j<B;j++)if(i!=j)f=m(f*(t.pr[i]-t.pr[j]));t.den[i]=f;if(f)for(int c=0;c<k;c++)r[d][i][c]=m(-eval(J,C[c],d,t.pr[i])*iv[f]);}for(int u=0;u<17;u++)if(cnt[u]>1){t.groups.push_back({u,cnt[u]});for(int der=0;der<cnt[u]-1;der++){Small a(k);for(int c=0;c<k;c++)a[c]=eval(J,C[c],d,u,der);if(any_of(a.begin(),a.end(),[](int v){return v!=0;}))bad[d].push_back(a);}}}}
 int dot(const Small&a,const Small&v){int z=0;for(int c=0;c<k;c++)z+=a[c]*v[c];return m(z);}
 U allowed(const Small&v){U s=(1u<<18)-1;for(int d=0;d<18;d++)for(auto&a:bad[d])if(dot(a,v)){s&=~(1u<<d);break;}return s;}
 void slopes(const Small&v,int R[18][B]){for(int d=0;d<18;d++)for(int i=0;i<B;i++){int z=0;for(int c=0;c<k;c++)z+=r[d][i][c]*v[c];R[d][i]=m(z);}}
 // Return every 10-mask that could make the simple evaluations of W
 // into linear functions for each i. Keep maximal candidate masks.
 bool simpleBad(const Small&v,int R[18][B]){vector<U> opts={(1u<<18)-1};for(int i=0;i<B;i++){U coll=0;for(int d=0;d<18;d++)if(!D[d].den[i])coll|=1u<<d;vector<U> next;for(int d=0;d<18;d++)if(D[d].den[i])for(int e=d+1;e<18;e++)if(D[e].den[i]){int delta=iv[det(aa(d),bb(d),aa(e),bb(e))];int a=m((R[d][i]*bb(e)-R[e][i]*bb(d))*delta),b=m((aa(d)*R[e][i]-aa(e)*R[d][i])*delta);U ok=coll;for(int h=0;h<18;h++)if(D[h].den[i]&&m(aa(h)*a+bb(h)*b)==R[h][i])ok|=1u<<h;if(__builtin_popcount(ok)<10)continue;for(U s:opts){U t=s&ok;if(__builtin_popcount(t)>=10)next.push_back(t);}}if(next.empty())return false;sort(next.begin(),next.end());next.erase(unique(next.begin(),next.end()),next.end());opts.swap(next);}return !opts.empty();}
};
vector<Small> projective(int k){vector<Small> V;for(int i=0;i<k;i++){int n=1;for(int j=i+1;j<k;j++)n*=17;for(int a=0;a<n;a++){Small v(k);v[i]=1;int t=a;for(int j=i+1;j<k;j++){v[j]=t%17;t/=17;}V.push_back(v);}}return V;}

struct MaskData{U mask;array<int,10> d;int wt[10];};
vector<MaskData> maskdata;
int maskidx[1<<18];
void masksInit(){fill(begin(maskidx),end(maskidx),-1);for(U mask=0;mask<(1u<<18);mask++)if(__builtin_popcount(mask)==10){MaskData M;M.mask=mask;int k=0;for(int d=0;d<18;d++)if(mask>>d&1)M.d[k++]=d;int n=10-(M.d[9]==17);for(int i=0;i<n;i++){int v=1;for(int j=0;j<n;j++)if(i!=j)v=m(v*(M.d[i]-M.d[j]));assert(v);M.wt[i]=iv[v];}if(n<10)M.wt[9]=16;maskidx[mask]=maskdata.size();maskdata.push_back(M);}}
struct QuadData{const Ex&ex;int V[7][18][13]={};QuadData(const Ex&ex,int R[18][B]):ex(ex){for(int e=0;e<7;e++)for(int d=0;d<18;d++){int rhs=0;for(int i=0;i<B;i++){int w=pw[ex.D[d].pr[i]][e],v=R[d][i];V[e][d][2*i]=m(2*w*v*aa(d));V[e][d][2*i+1]=m(2*w*v*bb(d));rhs-=w*v*v;}V[e][d][12]=m(rhs);}}
 // Return whether the relaxed quadratic compatibility system is consistent.
 bool test(const MaskData&M,int &rank)const{int gid[10],n=12;for(int k=0;k<10;k++){gid[k]=n;n+=ex.D[M.d[k]].groups.size();}assert(n<=27);int A[28][29]={};int use[28]={};rank=0;int len=10-(M.d[9]==17);
 for(int e=0;e<7;e++)for(int h=0;h<7-e;h++){int row[29]={};for(int k=0;k<10;k++){int d=M.d[k],f=d==17?(h==7-e-1?16:0):m(M.wt[k]*pw[d][h]);if(!f)continue;for(int j=0;j<12;j++)row[j]+=f*V[e][d][j];row[n]+=f*V[e][d][12];int g=gid[k];for(auto [u,c]:ex.D[d].groups)row[g++]=m(f*pw[u][e]);}for(int j=0;j<=12;j++)row[j==12?n:j]=m(row[j==12?n:j]);
 for(int j=0;j<n;j++)if(row[j]){if(use[j]){int z=row[j];for(int c=j;c<=n;c++)row[c]=m(row[c]-z*A[j][c]);}else{int z=iv[row[j]];for(int c=j;c<=n;c++)A[j][c]=m(row[c]*z);use[j]=1;rank++;goto nextrow;}}if(row[n])return false;
 nextrow:;}
 return true;}
};
#ifndef SIX_JETS_LIB
int main(int argc,char**argv){init();generate();masksInit();W shapesN=0,projN=0,allowN=0,masksN=0,simpleBadN=0,quadN=0,survN=0;W allowHist[19]={};int kmax=0;double start=omp_get_wtime();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):(int)shapes.size();
 #pragma omp parallel for schedule(dynamic,1) reduction(+:shapesN,projN,allowN,masksN,simpleBadN,quadN,survN,allowHist[:19]) reduction(max:kmax)
 for(int i=lo;i<hi;i++){auto s=shapes[i];if(maxline(s)==6)continue;Jet j(s);j.reduce();if(j.rank==15)continue;shapesN++;Ex ex(j);kmax=max(kmax,ex.k);auto vs=projective(ex.k);W n=0,ns=0,nq=0,sv=0;for(auto&v:vs){projN++;int R[18][B];ex.slopes(v,R);if(ex.simpleBad(v,R))ns++;U allow=ex.allowed(v);int a=__builtin_popcount(allow);allowHist[a]++;if(a>=10){allowN++;masksN+=binom(a,10);n++;QuadData Q(ex,R);for(U mask=allow;mask;mask=(mask-1)&allow)if(__builtin_popcount(mask)==10){int r;nq++;if(Q.test(maskdata[maskidx[mask]],r)){sv++;assert((i==6&&v==Small{1})||(i==242&&v==Small{0,1,0})||(i==25989&&v==Small{1,15,1,2})||(i==26169&&v==Small{1,5,16,1}));
 #pragma omp critical
 {cout<<"QUAD SURV "<<i<<" k "<<ex.k<<" mask "<<mask<<" rank "<<r<<" v";for(int c:v)cout<<" "<<c;cout<<" NEG";for(int p:s)cout<<" "<<p;cout<<endl;}}}}}simpleBadN+=ns;quadN+=nq;survN+=sv;if(ns){
 #pragma omp critical
 {cout<<"SIMPLE SURV "<<i<<" k "<<ex.k<<" num "<<ns<<" NEG";for(int p:s)cout<<" "<<p;cout<<endl;}}
 if(i%100==0){
 #pragma omp critical
 cout<<"TIME "<<i<<" "<<omp_get_wtime()-start<<endl;}}
 cout<<"EX "<<shapesN<<" projective "<<projN<<" allowed "<<allowN<<" masks "<<masksN<<" simpleSurv "<<simpleBadN<<" quad "<<quadN<<" quadSurv "<<survN<<" maxK "<<kmax<<" sec "<<omp_get_wtime()-start<<"\n";for(int a=0;a<=18;a++)if(allowHist[a])cout<<"ALLOW "<<a<<" COUNT "<<allowHist[a]<<"\n";assert(quadN==masksN&&simpleBadN==0);if(lo==0&&hi==(int)shapes.size())assert(shapesN==3286&&projN==111083&&masksN==7151285&&survN==38963);}

#endif
