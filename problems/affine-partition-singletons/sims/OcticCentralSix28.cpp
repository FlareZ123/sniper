// Exact complement/mask scan for central six-collinear octic low sets.
#include "OcticJet12.cpp"
using U64=uint64_t;
using Vec=array<int,9>;
struct Quad {int c[9][9]{};};
vector<Vec> null9(const vector<Vec>&rows,int k){Basis A(k);for(auto r:rows){Row a{};copy(r.begin(),r.end(),a.begin());A.add(a);}vector<Vec> out;for(int i=0;i<k;i++)if(!A.used[i]){Vec v{};v[i]=1;for(int j=k-1;j>=0;j--)if(A.used[j]){int s=0;for(int l=j+1;l<k;l++)s+=A.R[j][l]*v[l];v[j]=m(-s);}out.push_back(v);}return out;}
int dot9(const Vec&a,const Vec&b){int z=0;for(int i=0;i<9;i++)z+=a[i]*b[i];return m(z);}
vector<int>roots[17][17][17];
struct Data {
 S s;Jet J;vector<Row>C;int k;
 int pr[18][8]{},cnt[18][17]{};Vec slope[18][8],ev[18][8];vector<Vec> bad[18];
 Data(S ss):s(ss),J(ss),C(trace(J)),k(C.size()){
  assert(k==9);for(int a=0;a<18;a++){
   int A=a==17?1:a,Bb=a==17?0:1;
   for(int i=0;i<8;i++){pr[a][i]=m(A*x(s[i])+Bb*y(s[i]));cnt[a][pr[a][i]]++;}
   for(int i=0;i<8;i++){
    int u=pr[a][i];Vec z{};for(int j=0;j<k;j++){int t=0;for(int h=0;h<VARS;h++){auto[d,e]=J.vars[h];t+=C[j][h]*pw[A][d-e]*pw[Bb][e]*pw[u][8-d];}z[j]=m(t);}ev[a][i]=z;
    if(cnt[a][u]==1){int D=1;for(int j=0;j<8;j++)if(j!=i)D=m(D*(u-pr[a][j]));for(int j=0;j<k;j++)slope[a][i][j]=m(-z[j]*iv[D]);}else slope[a][i]={};
   }
   for(int u=0;u<17;u++)for(int h=0;h<cnt[a][u]-1;h++){Vec z{};for(int j=0;j<k;j++){int t=0;for(int l=0;l<VARS;l++){auto[d,e]=J.vars[l];int f=1;if(8-d<h)continue;for(int h0=0;h0<h;h0++)f=m(f*(8-d-h0));t+=C[j][l]*pw[A][d-e]*pw[Bb][e]*pw[u][8-d-h]*f;}z[j]=m(t);}bad[a].push_back(z);}
  }
  for(int a=0;a<17;a++)for(int i=0;i<3;i++)if(cnt[a][pr[a][i]]==1)for(int j=0;j<k;j++)assert(m(slope[a][i][j]+slope[a][5-i][j])==0);
 }
 bool compatibility(const vector<int>&ds,const vector<int>&wts,const Vec&v,int &rank)const{
  int n=16,base[18]{};for(int a:ds){base[a]=n;for(int u=0;u<17;u++)n+=cnt[a][u]>1;}assert(n<44);int A[45][46]{};bool used[45]{};rank=0;
  int ss[18][8]{};for(int a:ds)for(int i=0;i<8;i++)ss[a][i]=dot9(slope[a][i],v);
  for(int k=0;k<9;k++)for(int h=0;h<9-k;h++){
   int row[46]{};for(int j=0;j<12;j++){int a=ds[j],z=a==17?(h==8-k?16:0):m(wts[j]*pw[a][h]);if(!z)continue;
    for(int i=0;i<8;i++){int u=pr[a][i],r=ss[a][i];if(cnt[a][u]!=1)continue;int w=m(z*pw[u][k]);int t=m(2*w*r);row[2*i]+=t*(a==17?1:a);row[2*i+1]+=t*(a==17?0:1);row[n]-=w*r*r;}
    int p=base[a];for(int u=0;u<17;u++)if(cnt[a][u]>1)row[p++]=m(z*pw[u][k]);
   }
   for(int j=0;j<=n;j++)row[j]=m(row[j]);
   for(int j=0;j<n;j++)if(row[j]){if(used[j]){int z=row[j];for(int l=j;l<=n;l++)row[l]=m(row[l]-z*A[j][l]);}else{int z=iv[row[j]];for(int l=j;l<=n;l++)A[j][l]=m(row[l]*z);used[j]=true;rank++;goto next;}}
   if(row[n])return false;
   next:;
  }return true;
 }
};
struct Scanner{
 const Data& D;vector<Vec>N;vector<Quad>Q;vector<int>ds,wts;int d,nq;
 U64 prefixes=0,passed=0,compat=0;int x[9]{};
 Scanner(const Data&D,vector<Vec>N,vector<Quad>Q,vector<int>ds,vector<int>wts):D(D),N(N),Q(Q),ds(ds),wts(wts),d(N.size()),nq(Q.size()){}
 void check(){passed++;Vec v{};for(int j=0;j<d;j++)for(int l=0;l<9;l++)v[l]+=x[j]*N[j][l];for(int &z:v)z=m(z);int rank;if(D.compatibility(ds,wts,v,rank)){compat++;
   assert((D.s==S{4,7,8,9,10,13,17,272}));int j=0;while(!v[j])j++;int f=iv[v[j]];for(int &z:v)z=m(f*z);
   assert((v==Vec{0,1,0,0,0,0,0,8,0}));assert(ds.back()!=17);
   const int c[8]={12,1,12,5,16,5,0,0},b[8]={2,4,6,11,13,15,0,0};
   for(int a=0;a<17;a++)for(int i=0;i<8;i++)if(D.cnt[a][D.pr[a][i]]==1)assert(m(15*dot9(D.slope[a][i],v))==m(b[i]+c[i]*a*a));
   int cubic=0;for(int i=0;i<6;i++)cubic+=y(D.s[i])*pw[c[i]][3];assert(m(cubic)==6);
  }}
 void leaf(const int *val,const int *lin){prefixes++;int pos=-1,a=0,b=0,c=0;for(int t=0;t<nq;t++){a=Q[t].c[d-1][d-1];b=lin[t];c=val[t];if(a||b){pos=t;break;}if(c)return;}if(pos<0){for(int z=0;z<17;z++){x[d-1]=z;check();}return;}
  for(int z:roots[a][b][c]){bool ok=true;for(int t=0;t<nq;t++)if(t!=pos&&m(Q[t].c[d-1][d-1]*z*z+lin[t]*z+val[t])){ok=false;break;}if(ok){x[d-1]=z;check();}}
 }
 void rec(int j,int *val,int grad[][9]){
  if(j==d-1){int lin[12];for(int t=0;t<nq;t++)lin[t]=grad[t][d-1];leaf(val,lin);return;}
  int vv[12],gg[12][9];for(int t=0;t<nq;t++){vv[t]=val[t];for(int k=j+1;k<d;k++)gg[t][k]=grad[t][k];}
  for(int z=0;z<17;z++){x[j]=z;rec(j+1,vv,gg);for(int t=0;t<nq;t++){vv[t]=m(vv[t]+grad[t][j]+Q[t].c[j][j]*(2*z+1));for(int k=j+1;k<d;k++)gg[t][k]=m(gg[t][k]+Q[t].c[j][k]);}}
 }
 void run(){if(!d)return;for(int first=0;first<d-1;first++){fill(x,x+9,0);x[first]=1;int val[12]{},g[12][9]{};for(int t=0;t<nq;t++){val[t]=Q[t].c[first][first];for(int l=first+1;l<d;l++)g[t][l]=Q[t].c[first][l];}rec(first+1,val,g);}fill(x,x+9,0);x[d-1]=1;for(auto q:Q)if(q.c[d-1][d-1])return;check();}
};
int main(int argc,char**argv){init();for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int z=0;z<17;z++)if(!m(a*z*z+b*z+c))roots[a][b][c].push_back(z);
 vector<S> V={{6,7,8,9,10,11,17,272},{1,2,3,14,15,16,17,272},{5,7,8,9,10,12,17,272},{5,6,8,9,11,12,17,272},{5,6,7,10,11,12,17,272},{1,3,4,13,14,16,17,272},{4,7,8,9,10,13,17,272}};
 int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):7,mode=argc>3?atoi(argv[3]):0;
 for(int ti=lo;ti<hi;ti++){Data D(V[ti]);vector<int> masks;for(int mask=0;mask<(1<<18);mask++)if(__builtin_popcount((unsigned)mask)==12){if(mode==1&&!(mask>>17&1))continue;if(mode==2&&(mask>>17&1))continue;int neg=mask&((1<<17)|1);for(int a=1;a<17;a++)if(mask>>a&1)neg|=1<<(17-a);if(neg<mask)continue;masks.push_back(mask);}U64 pre=0,pass=0,co=0,done=0;double start=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,1) reduction(+:pre,pass,co,done)
 for(int mask:masks){vector<int>ds,wts;vector<Vec>rows;for(int a=0;a<18;a++)if(mask>>a&1){ds.push_back(a);rows.insert(rows.end(),D.bad[a].begin(),D.bad[a].end());}auto N=null9(rows,9);int d=N.size();if(!d){done++;continue;}
  int n=12-(ds.back()==17);for(int j=0;j<n;j++){int w=1;for(int l=0;l<n;l++)if(l!=j)w=m(w*(ds[j]-ds[l]));wts.push_back(iv[w]);}if(n<12)wts.push_back(16);
  vector<Quad>Q;int bound=n==11?8:9;
  for(int i=0;i<3;i++)for(int h=0;h<n-bound-1;h++){Quad q{};for(int j=0;j<n;j++){int a=ds[j],z=m(wts[j]*pw[a][h]*(y(D.s[i])*y(D.s[i])-a*a));if(!z)continue;assert(D.cnt[a][D.pr[a][i]]==1);Vec r{};for(int k=0;k<d;k++)r[k]=dot9(D.slope[a][i],N[k]);for(int k=0;k<d;k++)for(int l=k;l<d;l++)q.c[k][l]=m(q.c[k][l]+z*r[k]*r[l]*(k==l?1:2));}Q.push_back(q);}
  stable_sort(Q.begin(),Q.end(),[&](const Quad&a,const Quad&b){int ca=0,cb=0;for(int i=0;i<9;i++)for(int j=0;j<9;j++){ca+=a.c[i][j]!=0;cb+=b.c[i][j]!=0;}return ca>cb;});
  Scanner sc(D,N,Q,ds,wts);sc.run();pre+=sc.prefixes;pass+=sc.passed;co+=sc.compat;done++;
 }
 cout<<"TYPE "<<ti<<" MASKS "<<done<<" PREFIXES "<<pre<<" QPASS "<<pass<<" COMPAT "<<co<<" SEC "<<omp_get_wtime()-start<<endl;
 }
}
