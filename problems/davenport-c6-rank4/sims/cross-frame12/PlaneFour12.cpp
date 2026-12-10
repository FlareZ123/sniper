#define main oldmain12
#include "QuaternaryCross12.cpp"
#undef main
void symcoef4(Eq4& e,int h0,int c,W a,W b){for(int h=0;h<10;h++){auto[p,q]=pairs4[h];e[h0+h]=(e[h0+h]+c*(a[p]*b[q]+(p!=q?a[q]*b[p]:0)))%5;}}
long long directS=0,directC=0,commonC=0;
void disjoint(const Frame& A,const Frame& B,const Frame& C,Cross E,array<int,3> perm){Rows4 y={};for(int i=0;i<4;i++){y[0][i]={A.v[i][0],A.v[i][1],0,0};y[1][i]={0,0,B.v[i][0],B.v[i][1]};}
 // The A,B frames together are a basis. Enumerate every independent
 // ordered C basis map; a final exact centered-moment test is sufficient.
 for(int x=1;x<625;x++)for(int z=1;z<625;z++){
 W u=dec4(x),v=dec4(z);bool prop=false;for(int q=1;q<5;q++){bool same=true;for(int p=0;p<4;p++)if(v[p]!=q*u[p]%5)same=false;if(same)prop=true;}if(prop)continue;
 Mat N(4,Vec(2));for(int p=0;p<4;p++){N[p][0]=u[p];N[p][1]=v[p];}for(int i=0;i<4;i++)y[2][i]=emb4(N,C.v[i]);if(!noopp(y,3))continue;directC++;labeltest(y);
 }
}
void commonline(const Frame& A,const Frame& B,const Frame& C){
 // Pairwise distinct planes, each pair spans exactly three, total spans four.
 // A,B span e0,e1,e2. Their intersection is the projection onto A of
 // the other B basis vector after its exterior component is removed.
 for(int j=0;j<2;j++)for(int code=1;code<125;code++){
 W v=dec4(code);if(j==1&&v[2]!=0)continue;W l={v[0],v[1],0,0};if(l==W{})continue;Mat M(4,Vec(2));for(int p=0;p<4;p++){M[p][j]=p==2;M[p][1-j]=v[p];}
 Rows4 y={};for(int i=0;i<4;i++){y[0][i]=ext(A.v[i]);y[1][i]=emb4(M,B.v[i]);}if(!noopp(y,2))continue;
 for(int k=0;k<2;k++)for(int u=1;u<5;u++)for(int t=0;t<(k==1?1:5);t++){
 Mat N(4,Vec(2));for(int p=0;p<4;p++){N[p][k]=p==3;N[p][1-k]=(u*l[p]+(p==3?t:0))%5;}for(int i=0;i<4;i++)y[2][i]=emb4(N,C.v[i]);if(!noopp(y,3))continue;commonC++;labeltest(y);
 }
 }
}
int main(){init_sym3();init4();initSyms();initMasks();ifstream in("rank2_cross.tsv");string line;int orbit=0;while(in>>line){Cross E;if(line.size()!=64)abort();for(int i=0;i<64;i++)E[i]=line[i]-'0';array<Frame,3> f={physical_frame(E,0),physical_frame(E,1),physical_frame(E,2)};
 if(!validframe(f[0])||!validframe(f[1])||!validframe(f[2])){orbit++;continue;}
 array<int,3> p={0,1,2};do{disjoint(f[p[0]],f[p[1]],f[p[2]],E,p);commonline(f[p[0]],f[p[1]],f[p[2]]);}while(next_permutation(p.begin(),p.end()));cerr<<"orbit "<<orbit++<<" disjoint C "<<directC<<" common C "<<commonC<<' ';report();}
 if(orbit!=7)abort();ofstream out("rank4_plane_labels.tsv");for(auto& k:keys){for(int x:k)out<<x<<' ';out<<'\n';}cerr<<"COMPLETE plane\n";
}
