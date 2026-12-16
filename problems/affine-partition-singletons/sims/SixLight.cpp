#define SIX_JETS_LIB
#include "SixJets.cpp"
// Exact light-slice capacity in the surviving non-tangent sextic.
// D=11 selected directions (10 are enough to force the sextic exception).
template<int D> struct Light{
 array<int,D> ds;array<array<int,17>,D> need{};int table[17][17],shift[D-1][17];array<Cap,D-1> initial;int rowsNeed[17];W nodes=0,sols=0;array<int,23> pts;int np=0;
 Light(array<int,D> ds,const array<array<int,17>,D>&need):ds(ds),need(need){int d0=ds[0],d1=ds[1],delta=iv[det(aa(d0),bb(d0),aa(d1),bb(d1))];for(int u=0;u<17;u++){rowsNeed[u]=need[0][u];for(int v=0;v<17;v++){int X=m((u*bb(d1)-v*bb(d0))*delta),Y=m((aa(d0)*v-aa(d1)*u)*delta);table[u][v]=17*X+Y;}}for(int k=0;k<D-1;k++){int d=ds[k+1],A=m(aa(d)*x(table[1][0])+bb(d)*y(table[1][0])),B=m(aa(d)*x(table[0][1])+bb(d)*y(table[0][1]));assert(B);int s=m(A*iv[B]);for(int u=0;u<17;u++)shift[k][u]=m(s*u);for(int a=0;a<17;a++)for(int n=1;n<need[k+1][a];n++)initial[k].add(m(a*iv[B]));}}
 void rec(U rows,const array<Cap,D-1>&cap){nodes++;if(!rows){assert(np==23);for(auto c:cap)for(U a:c.a)assert(!a);sols++;return;}int best=100000,ubest=-1;U mb=0;for(U a=rows;a;a&=a-1){int u=__builtin_ctz(a);U c=ALL17;for(int k=0;k<D-1;k++)c&=rot(cap[k].a[0],17-shift[k][u]);int n=__builtin_popcount(c);if(n<rowsNeed[u])return;int opts=binom(n,rowsNeed[u]);if(opts<best){best=opts;ubest=u;mb=c;}}choose(rows^(1u<<ubest),ubest,rowsNeed[ubest],mb,cap);}
 void choose(U rows,int u,int k,U mb,array<Cap,D-1>cap){if(!k){rec(rows,cap);return;}for(U a=mb;a;a&=a-1){if(__builtin_popcount(a)<k)break;int v=__builtin_ctz(a);auto c=cap;for(int j=0;j<D-1;j++){int q=v+shift[j][u];if(q>=17)q-=17;c[j].take(q);}pts[np++]=table[u][v];choose(rows,u,k-1,a&(a-1),c);np--;}}
};
template<int D> void run(int lo,int hi){Jet J(shapes[26169]);J.reduce();Ex ex(J);Small v={1,5,16,1};int R[18][B];ex.slopes(v,R);int vel[12]={0,0,3,0,8,0,4,1,3,0,6,1};U allow=ex.allowed(v),bad=((1u<<18)-1)^178013u;assert(__builtin_popcount(allow)==12&&__builtin_popcount(bad)==6);W nodes=0,sols=0,cases=0;vector<pair<U,int>> tasks;for(U mask=allow;mask;mask=(mask-1)&allow)if(__builtin_popcount(mask)==D)for(int h=0;h<18;h++)if(bad>>h&1)tasks.push_back({mask,h});assert(tasks.size()==6*binom(12,D));if(hi<0)hi=tasks.size();assert(lo>=0&&hi<=(int)tasks.size());double start=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,1) reduction(+:nodes,sols,cases)
 for(int q=lo;q<hi;q++){auto[mask,h]=tasks[q];array<int,D> ds{};int k=0;for(int d=0;d<18;d++)if(mask>>d&1)ds[k++]=d;array<array<int,17>,D> need{};int A=h==17?0:1,Bb=h==17?1:h;for(int j=0;j<D;j++){int d=ds[j];need[j].fill(1);for(int i=0;i<6;i++){assert(ex.D[d].den[i]);int s=m(vel[2*i]*aa(d)+vel[2*i+1]*bb(d)+R[d][i]);need[j][m(A*ex.D[d].pr[i]+Bb*s)]++;}}Light<D> L(ds,need);L.rec(ALL17,L.initial);nodes+=L.nodes;sols+=L.sols;cases++;
 #pragma omp critical
 cout<<"CASE "<<q<<" mask "<<mask<<" time "<<h<<" nodes "<<L.nodes<<" sols "<<L.sols<<" sec "<<omp_get_wtime()-start<<endl;}
 cout<<"TOTAL D "<<D<<" cases "<<cases<<" nodes "<<nodes<<" sols "<<sols<<" sec "<<omp_get_wtime()-start<<endl;assert(!sols);}
int main(int argc,char**argv){init();generate();int d=argc>1?atoi(argv[1]):10,lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):-1;if(d==10)run<10>(lo,hi);else if(d==11)run<11>(lo,hi);else assert(false);}
