#include "OcticMask12.cpp"
struct MaskData{U mask;array<int,12>d;int wt[12];};vector<MaskData> maskdata;int maskidx[1<<18];
void masksInit(){fill(begin(maskidx),end(maskidx),-1);for(U mask=0;mask<(1u<<18);mask++)if(__builtin_popcount(mask)==12){MaskData M;M.mask=mask;int k=0;for(int d=0;d<18;d++)if(mask>>d&1)M.d[k++]=d;int n=12-(M.d[11]==17);for(int i=0;i<n;i++){int v=1;for(int j=0;j<n;j++)if(i!=j)v=m(v*(M.d[i]-M.d[j]));assert(v);M.wt[i]=iv[v];}if(n<12)M.wt[11]=16;maskidx[mask]=maskdata.size();maskdata.push_back(M);}}
struct QuadData{const Ex&ex;int V[9][18][17]{};QuadData(const Ex&ex,int R[18][B]):ex(ex){for(int e=0;e<9;e++)for(int d=0;d<18;d++){int rhs=0;for(int i=0;i<B;i++){int w=pw[ex.D[d].pr[i]][e],v=R[d][i];V[e][d][2*i]=m(2*w*v*aa(d));V[e][d][2*i+1]=m(2*w*v*bb(d));rhs-=w*v*v;}V[e][d][16]=m(rhs);}}
 bool test(const MaskData&M,int &rank)const{int gid[12],n=16;for(int k=0;k<12;k++){gid[k]=n;n+=ex.D[M.d[k]].groups.size();}assert(n<=44);int A[45][46]{};int use[45]{};rank=0;
 for(int e=0;e<9;e++)for(int h=0;h<9-e;h++){int row[46]{};for(int k=0;k<12;k++){int d=M.d[k],f=d==17?(h==9-e-1?16:0):m(M.wt[k]*pw[d][h]);if(!f)continue;for(int j=0;j<16;j++)row[j]+=f*V[e][d][j];row[n]+=f*V[e][d][16];int g=gid[k];for(auto [u,c]:ex.D[d].groups)row[g++]=m(f*pw[u][e]);}for(int j=0;j<=16;j++)row[j==16?n:j]=m(row[j==16?n:j]);
 for(int j=0;j<n;j++)if(row[j]){if(use[j]){int z=row[j];for(int c=j;c<=n;c++)row[c]=m(row[c]-z*A[j][c]);}else{int z=iv[row[j]];for(int c=j;c<=n;c++)A[j][c]=m(row[c]*z);use[j]=1;rank++;goto nextrow;}}if(row[n])return false;
 nextrow:;}
 return true;}
};
