Linear meansdiff(const Linear&Z){assert(Z.n==40);Linear L(40);for(const auto&r:Z.pivot)if(!r.empty()){EQ q(41);q[40]=r[40];for(int j=0;j<2;j++)for(int k=0;k<10;k++){q[10*j+k]=mod(r[20*j+k]+r[20*j+10+k]);q[20+10*j+k]=mod(r[20*j+k]-r[20*j+10+k]);}L.add(move(q));}return L;}
Linear projectdiff(const Linear&L){Linear D(20);for(int p=20;p<40;p++)if(!L.pivot[p].empty()){EQ r(21);for(int j=0;j<20;j++)r[j]=L.pivot[p][20+j];r[20]=L.pivot[p][40];D.add(move(r));}return D;}
Linear fixdiff(const Linear&L,const vector<int>&D){Linear M(20);for(int p=0;p<20;p++)if(!L.pivot[p].empty()){const auto&r=L.pivot[p];EQ q(21);for(int j=0;j<20;j++)q[j]=r[j];int rhs=r[40];for(int j=0;j<20;j++)rhs-=r[20+j]*D[j];q[20]=mod(rhs);M.add(move(q));}return M;}
Mat readmat(const vector<int>&v,int off){Mat a{};for(int p=0;p<10;p++){auto[i,j]=pairs_[p];a[i][j]=a[j][i]=v[off+p];}return a;}
vector<int> mdtoz(const vector<int>&m,const vector<int>&d){vector<int>z(40);for(int j=0;j<2;j++)for(int k=0;k<10;k++){z[20*j+k]=mod(m[10*j+k]+d[10*j+k]);z[20*j+10+k]=mod(m[10*j+k]-d[10*j+k]);}return z;}
void relzero(const Row&A,const Row&B,const Linear&TB,const Linear&Z,Stats&st,uint64_t&dt,uint64_t&dp,uint64_t&repeats){
 // C rank three with a repeated aligned pair. The other cases are already
 // covered by interchanging B and C to put a nonzero relation first.
 for(int j=0;j<2;j++){Linear R=Z;for(int k=0;k<10;k++){EQ r(41);r[20*j+k]=1;r[20*j+10+k]=4;R.add(move(r));}if(R.good)R.enumerate([&](const vector<int>&z){++repeats;extend(A,B,TB,z,st,true);});}
 // C basis. Its two difference contractions have ranks <=2 and disjoint images.
 Linear L=meansdiff(Z),D=projectdiff(L);
 D.enumerate([&](const vector<int>&d){++dt;Mat d0=readmat(d,0),d1=readmat(d,10);int r0=rankmat(d0),r1=rankmat(d1);if(r0==0||r1==0||r0>2||r1>2)return;vector<Vec>all(d0.begin(),d0.end());all.insert(all.end(),d1.begin(),d1.end());if(rowrank(all)!=r0+r1)return;++dp;Linear M=fixdiff(L,d);assert(M.good);M.enumerate([&](const vector<int>&m){extend(A,B,TB,mdtoz(m,d),st,true);});});
}
