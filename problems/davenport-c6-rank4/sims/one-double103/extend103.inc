// Extension of the contraction system. All arithmetic is in F5.
using Mat=array<array<int,4>,4>;
struct ZData { array<Mat,4> z{}; int rank=0; vector<int> relation; };
int rowrank(const vector<Vec>&rows){Linear L(4);for(auto a:rows){EQ r(5);for(int i=0;i<4;i++)r[i]=a[i];L.add(move(r));}return L.r;}
int rankmat(const Mat&m){return rowrank(vector<Vec>(m.begin(),m.end()));}
Vec mv(const Mat&m,const Vec&v){Vec a{};for(int i=0;i<4;i++)for(int j=0;j<4;j++)a[i]+=m[i][j]*v[j];for(int&i:a)i%=5;return a;}
Mat matsum(Mat a,const Mat&b,int k=1){for(int i=0;i<4;i++)for(int j=0;j<4;j++)a[i][j]=mod(a[i][j]+k*b[i][j]);return a;}
int zeval(const Mat&z,const Vec&a,const Vec&b){auto u=mv(z,b);int t=0;for(int i=0;i<4;i++)t+=u[i]*a[i];return t%5;}
ZData parseZ(const vector<int>&zv){ZData z;for(int k=0;k<4;k++)for(int p=0;p<10;p++){auto[i,j]=pairs_[p];z.z[k][i][j]=z.z[k][j][i]=zv[10*k+p];}
 Linear L(4);for(int p=0;p<10;p++){EQ r(5);for(int k=0;k<4;k++)r[k]=zv[10*k+p];L.add(move(r));}z.rank=L.r;if(z.rank==3)z.relation=L.solve({1});return z;}
void zc(EQ&r,const Mat&z,int off,const Vec&a,int m=1){auto p=mv(z,a);for(int i=0;i<4;i++)r[off+i]=mod(r[off+i]+m*p[i]);}
int eval(const vector<int>&t,const Vec&a,const Vec&b,const Vec&c){int s=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)s+=t[tidx[i][j][k]]*a[i]*b[j]*c[k];return s%5;}
int trank(const vector<int>&t){Linear L(4);for(auto[i,j]:pairs_){EQ r(5);for(int k=0;k<4;k++)r[k]=t[tidx[i][j][k]];L.add(move(r));}return L.r;}
Vec mean(const Row&R,int j){return scale(sum(R[2*j],R[2*j+1]),3);}
Vec diff(const Row&R,int j){return scale(sum(R[2*j],R[2*j+1],-1),3);}
Linear tbase(const Row&A,const Row&B){Linear L(20);for(auto R:{A,B})for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++){EQ r(21);r[20]=1;tc(r,0,R[i],R[j],R[k],4);L.add(move(r));}
 // Under the one-double hypotheses both opposite two-row spans are four,
 // so the B cross-group mixed contractions vanish globally.
 for(int k=0;k<4;k++){EQ r(21);tc(r,0,diff(B,0),mean(B,1),basis(k),4);L.add(move(r));r=EQ(21);tc(r,0,mean(B,0),diff(B,1),basis(k),4);L.add(move(r));}
 return L;}
Linear cbase(const ZData&z){Linear L(16);
 // Symmetry T(C_i,C_j,e_k)=T(C_j,C_i,e_k).
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=0;k<4;k++){EQ r(17);zc(r,z.z[i],4*j,basis(k));zc(r,z.z[j],4*i,basis(k),-1);L.add(move(r));}
 if(z.rank==3)for(int k=0;k<4;k++){EQ r(17);for(int i=0;i<4;i++)r[4*i+k]=z.relation[i];L.add(move(r));}
 // C cross-group mixed terms vanish globally. In a C basis the
 // difference-difference term is also zero, by G1 and those mixed zeros.
 Mat d0=matsum(z.z[0],z.z[1],-1),d1=matsum(z.z[2],z.z[3],-1);
 for(int k=0;k<4;k++){EQ r(17);zc(r,d0,8,basis(k));zc(r,d0,12,basis(k));L.add(move(r));r=EQ(17);zc(r,d1,0,basis(k));zc(r,d1,4,basis(k));L.add(move(r));if(z.rank==4){r=EQ(17);zc(r,d0,8,basis(k));zc(r,d0,12,basis(k),-1);L.add(move(r));}}
 return L;}
Linear joined(const Linear&TB,const Linear&CB,const Row&A,const Row&B,const ZData&z){Linear L(36);for(const auto&r:TB.pivot)if(!r.empty()){EQ q(37);for(int k=0;k<20;k++)q[k]=r[k];q[36]=r[20];L.add(move(q));}if(!TB.good){L.good=false;return L;}
 for(const auto&r:CB.pivot)if(!r.empty()){EQ q(37);for(int k=0;k<16;k++)q[20+k]=r[k];q[36]=r[16];L.add(move(q));}
 // G4 with A and B singleton, respectively. Unknown tensor entries are
 // the first 20 variables; C_i coordinates the final 16.
 for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){
  auto[i,j]=pairid(d,s);auto[ii,jj]=pairid(d,1^s^bbit(d,k));
  for(int swap=0;swap<2;swap++){const Row&X=swap?B:A;const Row&Y=swap?A:B;EQ r(37);r[36]=1;tc(r,0,Y[i],Y[j],X[k],4);zc(r,z.z[ii],20+4*jj,X[k^d]);if(!L.add(move(r)))return L;}
 }
 return L;}
Linear projectC(const Linear&L){Linear C(16);if(!L.good){C.good=false;return C;}for(int p=20;p<36;p++)if(!L.pivot[p].empty()){EQ r(17);for(int j=0;j<16;j++)r[j]=L.pivot[p][20+j];r[16]=L.pivot[p][36];C.add(move(r));}return C;}
Linear fixC(const Linear&L,const Row&C,const ZData&z){Linear T(20);for(int p=0;p<20;p++)if(!L.pivot[p].empty()){auto&r=L.pivot[p];EQ q(21);for(int j=0;j<20;j++)q[j]=r[j];int rhs=r[36];for(int i=0;i<4;i++)for(int k=0;k<4;k++)rhs-=r[20+4*i+k]*C[i][k];q[20]=mod(rhs);T.add(move(q));}
 for(int i=0;i<4;i++)for(int p=0;p<10;p++){auto[j,k]=pairs_[p];EQ q(21);q[20]=z.z[i][j][k];tc(q,0,C[i],basis(j),basis(k),4);if(!T.add(move(q)))return T;}
 return T;}
bool literal(const Row&A,const Row&B,const Row&C,const vector<int>&t){array<Row,3> R={A,B,C};for(const Row&X:R)for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(eval(t,X[i],X[j],X[k])!=1)return false;
 for(int i=0;i<4;i++)for(int j=0;j<4;j++){if(eval(t,A[i],B[j],C[i^j])!=1)return false;for(int k=0;k<4;k++){int s=0;for(int h=0;h<4;h++)s+=eval(t,A[i^h],B[j^h],C[k^h]);if(s%5!=2)return false;}}
 for(int x=0;x<3;x++)for(int y=0;y<3;y++)if(x!=y)for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){int z=3-x-y;auto[i,j]=pairid(d,s);auto[ii,jj]=pairid(d,1^s^bbit(d,k));if((eval(t,R[x][i],R[x][j],R[y][k])+eval(t,R[z][ii],R[z][jj],R[y][k^d]))%5!=1)return false;}return true;}
Linear centered(const Row&A,const Row&B,const Row&C,const vector<int>&t){Linear L(4);array<Row,3> R={A,B,C};Vec total{};for(auto X:R)for(auto x:X)total=sum(total,x);for(int e=0;e<4096;e++){int parity=0;Vec v=scale(total,3);for(int g=0;g<12;g++)if((e>>g)&1){parity^=g+4;v=sum(v,R[g/4][g%4],-1);}if(parity)continue;EQ r(5);for(int j=0;j<4;j++)r[j]=v[j];r[4]=mod((e==0?1:e==4095?4:0)-eval(t,v,v,v));if(!L.add(move(r)))return L;}return L;}
struct Stats{uint64_t zs=0,rank=0,cr=0,joined=0,cand=0,cvalid=0,tf=0,top=0,center=0;void print()const{cout<<" Z="<<zs<<" rank="<<rank<<" cs="<<cr<<" joint="<<joined<<" c="<<cand<<" cvalid="<<cvalid<<" tf="<<tf<<" top="<<top<<" center="<<center;}};
void extend(const Row&A,const Row&B,const Linear&TB,const vector<int>&zv,Stats&st,bool relzero=false){++st.zs;ZData z=parseZ(zv);if(z.rank<3)return;
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(z.z[i]!=z.z[j])for(int c=1;c<5;c++){bool prop=true;for(int k=0;k<4;k++)for(int l=0;l<4;l++)if(z.z[i][k][l]!=c*z.z[j][k][l]%5)prop=false;if(prop)return;}
 if(relzero&&z.rank==3&&z.z[0]!=z.z[1]&&z.z[2]!=z.z[3])return; // then choose C as the nonzero-relation B instead
 if(z.rank==4){Mat d0=matsum(z.z[0],z.z[1],-1),d1=matsum(z.z[2],z.z[3],-1);if(rankmat(d0)>2||rankmat(d1)>2)return;vector<Vec>all(d0.begin(),d0.end());all.insert(all.end(),d1.begin(),d1.end());if(rowrank(all)!=rankmat(d0)+rankmat(d1))return;}
 ++st.rank;Linear CB=cbase(z);if(CB.r==16)return;++st.cr;Linear L=joined(TB,CB,A,B,z);if(!L.good)return;++st.joined;Linear C0=projectC(L);
 C0.enumerate([&](const vector<int>&cv){++st.cand;Row C{};for(int i=0;i<4;i++)for(int j=0;j<4;j++)C[i][j]=cv[4*i+j];if(!validrow(C)||!noopp(A,C)||!noopp(B,C)||rowrank(vector<Vec>(C.begin(),C.end()))!=z.rank)return;
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(zeval(z.z[i],C[j],C[k])!=1)return;
 ++st.cvalid;Linear TL=fixC(L,C,z);if(!TL.good)return;++st.tf;TL.enumerate([&](const vector<int>&t){if(trank(t)!=4)return;assert(literal(A,B,C,t));++st.top;Linear LL=centered(A,B,C,t);if(!LL.good)return;LL.enumerate([&](const vector<int>&l){++st.center;cout<<"SURVIVOR";for(auto R:{A,B,C})for(auto v:R)cout<<" "<<encode(v);cout<<" T";for(auto k:t)cout<<" "<<k;cout<<" L";for(auto k:l)cout<<" "<<k;cout<<endl;});});});
}
