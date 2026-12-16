#include "CrossFrame12.hpp"
long long lin_ok=0,lin_systems=0,lin_total=0,lin_max=0,lin_solutions=0,lin_embedding=0;
map<int,long long> lin_dim_hist;
struct Emb {Mat M;};
// A is a full rank physical frame. Solve the G4 singleton-C equations
// linearly in the B embedding M and the symmetric C contractions S.
// Cross tensor components have local basis indices b,c in B,C.
vector<Emb> fitB(const Frame& A,const Frame& B,const Frame& C,const FT& F,const array<int,3>& perm,const array<int,24>* rhs=nullptr){
 int rb=B.r,rc=C.r,nb=3*rb,ns=6*rc,n=nb+ns;Gauss gs(n);lin_systems++;
 int f[3][3][3]={};for(int p=0;p<3;p++)for(int q=0;q<rb;q++)for(int l=0;l<rc;l++)f[p][q][l]=fval(F,perm,p,B.bas[q],C.bas[l]);
 for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){
 int i=pairidx(d,s),j=pairidx(d,1^s^ell(d,k));Eq e={};
 for(int l=0;l<rc;l++)for(int h=0;h<6;h++){auto [p,q]=sym2[h];e[6*l+h]=(C.v[k][l]*(A.v[i][p]*A.v[i^d][q]+(p!=q?A.v[i][q]*A.v[i^d][p]:0)))%5;}
 for(int p=0;p<3;p++){int u=0;for(int q=0;q<rb;q++)for(int l=0;l<rc;l++)u+=f[p][q][l]*B.v[j^d][q]*C.v[k^d][l];u%=5;for(int b=0;b<rb;b++)e[ns+p*rb+b]=u*B.v[j][b]%5;}
 e[n]=rhs?(*rhs)[(d-1)*8+s*4+k]:1;if(!gs.add(e))return {};
 }
 for(int l=0;l<rc;l++)for(int a=0;a<rb;a++)for(int b=a+1;b<rb;b++){
 Eq e={};for(int p=0;p<3;p++){e[ns+p*rb+a]=f[p][b][l];e[ns+p*rb+b]=mod(-f[p][a][l]);}if(!gs.add(e))return {};
 }
 // Eliminate the symmetric contractions first. The suffix equations are
 // precisely the projection onto embedding entries; do not enumerate free S.
 Gauss proj(nb);for(int i=ns;i<n;i++)if(gs.a[i][i]){
 Eq e={};for(int j=ns;j<=n;j++)e[j-ns]=gs.a[i][j];if(!proj.add(e))abort();}
 lin_ok++;lin_dim_hist[nb-proj.r]++;long long cnt=proj.count();lin_total+=cnt;lin_max=max(lin_max,cnt);
 vector<Emb> out;
 proj.each([&](const Vec& x){lin_solutions++;Mat M(3,Vec(rb));for(int p=0;p<3;p++)for(int q=0;q<rb;q++)M[p][q]=x[p*rb+q];if(rank5(M)!=rb)return;
 // Substitute M into the pivot equations and impose S_l M = F_l.
 Gauss contractions(ns);for(int i=0;i<ns;i++)if(gs.a[i][i]){
 Eq e={};for(int j=0;j<ns;j++)e[j]=gs.a[i][j];int rhs=gs.a[i][n];for(int j=0;j<nb;j++)rhs-=gs.a[i][ns+j]*x[j];e[ns]=mod(rhs);if(!contractions.add(e))return;}
 for(int l=0;l<rc;l++)for(int p=0;p<3;p++)for(int b=0;b<rb;b++){
 Eq e={};for(int h=0;h<6;h++){auto [i,j]=sym2[h];if(i==p)e[6*l+h]=M[j][b];else if(j==p)e[6*l+h]=M[i][b];}e[ns]=f[p][b][l];if(!contractions.add(e))return;}
 lin_embedding++;out.push_back({M});
 });return out;
}

void calibrate(){
 init_sym3();
 Frame A{3,{0,1,2},{{{1,0,0},{0,1,0},{0,0,1},{2,3,4}}}};
 Vec t={1,4,2,3,1,1,0,2,4,3};
 for(int rb=2;rb<=3;rb++)for(int rc=2;rc<=3;rc++){
  Frame B{rb,{0,1},{{{1,0,0},{0,1,0},{2,1,0},{1,3,0}}}};
  Frame C{rc,{0,1},{{{1,0,0},{0,1,0},{1,2,0},{2,3,0}}}};
  if(rb==3){B.bas.push_back(2);B.v[2][2]=1;B.v[3][2]=3;}
  if(rc==3){C.bas.push_back(2);C.v[2][2]=1;C.v[3][2]=2;}
  Mat MB={{1,2},{2,0},{3,1}},MC={{0,1},{1,3},{2,1}};
  if(rb==3){MB[0].push_back(0);MB[1].push_back(0);MB[2].push_back(1);}
  if(rc==3){MC[0].push_back(0);MC[1].push_back(0);MC[2].push_back(1);}
  if(rank5(MB)!=rb||rank5(MC)!=rc)abort();
  FT F={};for(int p=0;p<3;p++)for(int b=0;b<rb;b++)for(int c=0;c<rc;c++){
   V e={},f={},g={};e[p]=f[b]=g[c]=1;
   F[p*9+b*3+c]=value(t,e,emb(MB,f),emb(MC,g));}
  array<int,24> rhs={};for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){
   int i=pairidx(d,s),j=pairidx(d,1^s^ell(d,k));
   rhs[(d-1)*8+s*4+k]=(value(t,A.v[i],A.v[i^d],emb(MC,C.v[k]))+
     value(t,emb(MB,B.v[j]),emb(MB,B.v[j^d]),emb(MC,C.v[k^d])))%5;}
  auto es=fitB(A,B,C,F,{0,1,2},&rhs);bool ok=false;for(auto& e:es)if(e.M==MB)ok=true;
  if(!ok){cerr<<"calibration failed "<<rb<<' '<<rc<<'\n';abort();}
 }
 lin_ok=lin_systems=lin_total=lin_max=lin_solutions=lin_embedding=0;lin_dim_hist.clear();
 cerr<<"four synthetic embedding calibrations PASS\n";
}
int main(){
 calibrate();long long profiles=0,rank222=0;map<int,long long> flat_hist;set<Cross> es;
 auto counts=enumerate_cross([&](const FT& F,const Rel& a,const Rel& b,const Rel& c){
  array<Rel,3> rs={a,b,c};array<Local,3> L={local(F,0,a),local(F,1,b),local(F,2,c)};
  int fr[3]={L[0].flat,L[1].flat,L[2].flat};if(*min_element(fr,fr+3)<2)abort();
  flat_hist[100*fr[0]+10*fr[1]+fr[2]]++;
  if(fr[0]==2&&fr[1]==2&&fr[2]==2){rank222++;es.insert(canonical(physical(F,rs)));}
  // Every physical rank dominates the cross flattening rank. In a rank-two
  // row equality holds, so its local quotient is forced; rank-three rows
  // instead use the complete three-dimensional relation frame.
  for(int r0=fr[0];r0<=3;r0++)for(int r1=fr[1];r1<=3;r1++)for(int r2=fr[2];r2<=3;r2++){
   int rr[3]={r0,r1,r2};int p=0;while(p<3&&rr[p]!=3)p++;if(p==3)continue;profiles++;
   int q=(p+1)%3,r=(p+2)%3;Frame A=frame(rs[p],L[p],3),B=frame(rs[q],L[q],rr[q]),C=frame(rs[r],L[r],rr[r]);
   if(!fitB(A,B,C,F,{p,q,r}).empty()){cerr<<"full-row lift survived\n";abort();}
  }
 });
 cout<<"relations "<<counts.relations<<" consistent "<<counts.consistent<<" cross tensors "<<counts.tensors<<'\n';
 cout<<"flatten ranks";for(auto [k,v]:flat_hist)cout<<' '<<k<<':'<<v;cout<<'\n';
 cout<<"profiles "<<profiles<<" linear consistent "<<lin_ok<<" projected assignments "<<lin_total<<" max "<<lin_max<<" checked "<<lin_solutions<<" embeddings "<<lin_embedding<<'\n';
 cout<<"rank222 "<<rank222<<" physical cross orbits "<<es.size()<<'\n';
 if(counts.relations!=50970||counts.consistent!=2111||counts.tensors!=749955||profiles!=792028||lin_ok!=619154||lin_total!=15557986||lin_solutions!=lin_total||lin_embedding||rank222!=1540||es.size()!=7)return 1;
 ofstream out("rank2_cross.tsv");for(const auto& E:es){for(auto x:E)out<<int(x);out<<'\n';}
 return 0;
}
