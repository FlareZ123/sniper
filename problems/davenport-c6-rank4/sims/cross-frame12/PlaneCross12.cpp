#include "CrossFrame12.hpp"
using Slices=array<array<array<int,3>,3>,2>;
using Rows=array<array<V,4>,3>;
V vec(int x){return {x%5,x/5%5,x/25};}
int code(V x){return x[0]+5*x[1]+25*x[2];}
Mat columns(V a,V b){Mat m(3,Vec(2));for(int i=0;i<3;i++){m[i][0]=a[i];m[i][1]=b[i];}return m;}
V unit(int i){V x={};x[i]=1;return x;}
void symcoef(Eq& e,int h0,int c,V a,V b){for(int h=0;h<6;h++){auto [p,q]=sym2[h];e[h0+h]=(e[h0+h]+c*(a[p]*b[q]+(p!=q?a[q]*b[p]:0)))%5;}}
long long bcases=0,sliceSystems=0,sliceAssignments=0,mcSystems=0,mcAssignments=0,finalSystems=0,solutions=0,rank2Solutions=0;
map<int,long long> byOrbit;
set<vector<int>> normalforms;
// Canonical physical normal form: normalize the first three independent
// singleton positions to coordinate basis after each permitted index symmetry.
vector<int> canonical_actual(const Rows& y,const Vec& t){vector<int> best;array<int,3> rows={0,1,2};do{array<int,3> map={1,2,3};do{int m[4]={0,map[0],map[1],map[2]};for(int a=0;a<4;a++)for(int b=0;b<4;b++){
 int shift[3]={a,b,a^b};vector<V> labels;Mat basis;for(int r=0;r<3;r++)for(int i=0;i<4;i++){V u=y[rows[r]][m[i]^shift[r]];labels.push_back(u);if(basis.size()<3){Mat next=basis;next.push_back(Vec(u.begin(),u.end()));if(rank5(next)>int(basis.size()))basis=next;}}
 if(basis.size()!=3)abort();array<int,125> coord;coord.fill(-1);for(int k=0;k<125;k++){V v=vec(k),u={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)u[j]=(u[j]+v[i]*basis[i][j])%5;coord[code(u)]=k;}
 vector<int> key;for(V u:labels)key.push_back(coord[code(u)]);for(auto p:sym3){V u={},v={},w={};copy(basis[p[0]].begin(),basis[p[0]].end(),u.begin());copy(basis[p[1]].begin(),basis[p[1]].end(),v.begin());copy(basis[p[2]].begin(),basis[p[2]].end(),w.begin());key.push_back(value(t,u,v,w));}if(best.empty()||key<best)best=key;
 }}while(next_permutation(map.begin(),map.end()));}while(next_permutation(rows.begin(),rows.end()));return best;}
bool literal_check(const Rows& y,const Vec& t,Cross E,array<int,3> perm){
 for(int r=0;r<3;r++)for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(value(t,y[r][i],y[r][j],y[r][k])!=1)return false;
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)if(value(t,y[0][i],y[1][j],y[2][k])!=cross_value(E,perm,i,j,k))return false;
 for(int r=0;r<3;r++){int p=(r+1)%3,q=(r+2)%3;for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){int i=pairidx(d,s),j=pairidx(d,1^s^ell(d,k));if((value(t,y[p][i],y[p][i^d],y[r][k])+value(t,y[q][j],y[q][j^d],y[r][k^d]))%5!=1)return false;}}
 return true;
}
void finishC(int dim,const Rows& in,const Frame& C,const Slices& S,Cross E,array<int,3> perm,int orbit){
 Gauss gs(16); // ten common tensor entries followed by six embedding entries
 if(dim==2){for(int h=0;h<10;h++)if(sym3[h][2]==2){Eq e={};e[h]=1;gs.add(e);}for(int j=0;j<2;j++){Eq e={};e[10+4+j]=1;gs.add(e);}}
 for(int r=0;r<2;r++)for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++){Eq e={};coeff(e,in[r][i],in[r][j],in[r][k]);e[16]=1;if(!gs.add(e))return;}
 // S_0 M e_1 = S_1 M e_0 by symmetry.
 for(int i=0;i<3;i++){Eq e={};for(int j=0;j<3;j++){e[10+2*j+1]=S[0][i][j];e[10+2*j]=mod(-S[1][i][j]);}if(!gs.add(e))return;}
 for(int r=0;r<2;r++){int oth=1-r;for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){
 int i=pairidx(d,s),j=pairidx(d,1^s^ell(d,k));Eq e={};coeff(e,in[oth][j],in[oth][j^d],in[r][k^d]);
 for(int p=0;p<3;p++){int u=0;for(int l=0;l<2;l++)for(int q=0;q<3;q++)u+=C.v[i][l]*S[l][p][q]*in[r][k][q];u%=5;for(int a=0;a<2;a++)e[10+2*p+a]=u*C.v[i^d][a]%5;}
 e[16]=1;if(!gs.add(e))return;
 }}
 Gauss proj(6);for(int i=10;i<16;i++)if(gs.a[i][i]){Eq e={};for(int j=10;j<=16;j++)e[j-10]=gs.a[i][j];if(!proj.add(e))abort();}
 mcSystems++;mcAssignments+=proj.count();proj.each([&](const Vec& x){Mat M(3,Vec(2));for(int i=0;i<3;i++)for(int j=0;j<2;j++)M[i][j]=x[2*i+j];if(rank5(M)!=2)return;Rows y=in;for(int i=0;i<4;i++)y[2][i]=emb(M,C.v[i]);
 // Literal nonzero and no opposite requirements, independent of coordinates.
 vector<V> labels;for(auto& row:y)for(V u:row){if(u==V{0,0,0})return;for(V v:labels){bool opp=true;for(int p=0;p<3;p++)if((u[p]+v[p])%5)opp=false;if(opp)return;}labels.push_back(u);}
 Gauss ts(10);for(int i=0;i<10;i++)if(gs.a[i][i]){Eq e={};for(int j=0;j<10;j++)e[j]=gs.a[i][j];int rhs=gs.a[i][16];for(int j=0;j<6;j++)rhs-=gs.a[i][10+j]*x[j];e[10]=mod(rhs);if(!ts.add(e))return;}
 for(int l=0;l<2;l++)for(int i=0;i<3;i++)for(int j=i;j<3;j++){Eq e={};coeff(e,unit(i),unit(j),emb(M,unit(l)));e[10]=S[l][i][j];if(!ts.add(e))return;}
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++){Eq e={};coeff(e,y[2][i],y[2][j],y[2][k]);e[10]=1;if(!ts.add(e))return;}
 finalSystems++;ts.each([&](const Vec& t){if(!literal_check(y,t,E,perm)){cerr<<"literal failure\n";abort();}solutions++;byOrbit[orbit]++;if(dim==2){rank2Solutions++;cerr<<"DIM2 SOLUTION\n";return;}normalforms.insert(canonical_actual(y,t));});
 });
}
void processB(int dim,const Frame& A,const Frame& B,const Frame& C,const Mat& M,Cross E,array<int,3> perm,int orbit){
 bcases++;Rows y={A.v,B.v,C.v};for(int i=0;i<4;i++)y[1][i]=emb(M,B.v[i]);Gauss gs(12);if(dim==2){for(int l=0;l<2;l++)for(int h=0;h<6;h++)if(sym2[h].second==2){Eq e={};e[6*l+h]=1;gs.add(e);}}
 for(int l=0;l<2;l++)for(int i=0;i<2;i++)for(int j=0;j<2;j++){Eq e={};symcoef(e,6*l,1,unit(i),emb(M,unit(j)));e[12]=cross_value(E,perm,A.bas[i],B.bas[j],C.bas[l]);if(!gs.add(e))return;}
 for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){int i=pairidx(d,s),j=pairidx(d,1^s^ell(d,k));Eq e={};for(int l=0;l<2;l++){symcoef(e,6*l,C.v[k][l],y[0][i],y[0][i^d]);symcoef(e,6*l,C.v[k^d][l],y[1][j],y[1][j^d]);}e[12]=1;if(!gs.add(e))return;}
 sliceSystems++;sliceAssignments+=gs.count();gs.each([&](const Vec& x){Slices S={};for(int l=0;l<2;l++)for(int h=0;h<6;h++){auto [p,q]=sym2[h];S[l][p][q]=S[l][q][p]=x[6*l+h];}finishC(dim,y,C,S,E,perm,orbit);});
}
int main(){init_sym3();
 ifstream in("rank2_cross.tsv");string line;int orbit=0;while(in>>line){Cross E;if(line.size()!=64)abort();for(int i=0;i<64;i++){if(line[i]<'0'||line[i]>'4')abort();E[i]=line[i]-'0';}for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(E[i*16+j*4+(i^j)]!=1)abort();for(int j=0;j<4;j++)for(int k=0;k<4;k++){int s=0;for(int h=0;h<4;h++)s+=E[h*16+(j^h)*4+(k^h)];if(s%5!=2)abort();}array<Frame,3> fs={physical_frame(E,0),physical_frame(E,1),physical_frame(E,2)};
 long long stB=bcases,stS=sliceAssignments,stM=mcAssignments,stSol=solutions;
 // A dimension-two realization can use any single row as the common basis.
 for(int x=1;x<25;x++)for(int y=1;y<25;y++){Mat m=columns(vec(x),vec(y));if(rank5(m)==2)processB(2,fs[0],fs[1],fs[2],m,E,{0,1,2},orbit);}
 // In a dimension-three realization, choose an ordered pair of distinct
 // physical row planes A,B. Choose a basis label of B outside A as e_2.
 array<int,3> p={0,1,2};do{for(int j=0;j<2;j++)for(int k=1;k<125;k++){
 V v=vec(k);if(j==1&&v[2]!=0)continue;Mat m=j==0?columns(unit(2),v):columns(v,unit(2));if(rank5(m)==2)processB(3,fs[p[0]],fs[p[1]],fs[p[2]],m,E,p,orbit);
 }}while(next_permutation(p.begin(),p.end()));
 cerr<<"orbit "<<orbit<<" B "<<bcases-stB<<" S assignments "<<sliceAssignments-stS<<" M assignments "<<mcAssignments-stM<<" solutions "<<solutions-stSol<<'\n';orbit++;}
 Rows ref;int r[12]={17,17,23,23,55,55,80,80,68,68,93,93};for(int i=0;i<12;i++)ref[i/4][i%4]=vec(r[i]);Vec t={1,4,0,0,0,1,1,0,0,0};auto canon=canonical_actual(ref,t);
 cerr<<"B "<<bcases<<" S systems "<<sliceSystems<<" S assignments "<<sliceAssignments<<" M systems "<<mcSystems<<" M assignments "<<mcAssignments<<" final systems "<<finalSystems<<" solutions "<<solutions<<" dim2 "<<rank2Solutions<<" normal forms "<<normalforms.size()<<" reference match "<<(normalforms.size()==1&&*normalforms.begin()==canon)<<'\n';
 for(auto& nf:normalforms){for(int x:nf)cerr<<x<<' ';cerr<<'\n';}
 return (orbit==7&&bcases==9408&&sliceAssignments==654&&mcAssignments==606&&solutions==72&&rank2Solutions==0&&normalforms.size()==1&&*normalforms.begin()==canon)?0:1;
}
