#define main field_main
#include "au_balanced_ternary64.cpp"
#undef main
#include <map>
using Mat=array<int,4>;
int project(V z){return z[0]?mul(z[1],iv[z[0]]):K;}
Mat prod(Mat A,Mat B){return {add(mul(A[0],B[0]),mul(A[1],B[2])),add(mul(A[0],B[1]),mul(A[1],B[3])),add(mul(A[2],B[0]),mul(A[3],B[2])),add(mul(A[2],B[1]),mul(A[3],B[3]))};}
int determinant(Mat A){return sub(mul(A[0],A[3]),mul(A[1],A[2]));}
Mat inverse(Mat A){int d=iv[determinant(A)];return {mul(d,A[3]),mul(d,ng[A[1]]),mul(d,ng[A[2]]),mul(d,A[0])};}
Mat frob(Mat A,int e){for(int& x:A)x=powf(x,e);return A;}
// literal F3 rank 12 of the graph evaluation on K^2
bool singular(Mat Q,Mat Z,int k,int e){int m[12][12]={};for(int c=0;c<12;c++){int u=c<6?pw[c]:0,v=c>=6?pw[c-6]:0;int lu=mul(k,powf(u,e)),lv=mul(k,powf(v,e));int a=add(add(mul(Q[0],lu),mul(Q[1],lv)),add(mul(Z[0],u),mul(Z[1],v)));int b=add(add(mul(Q[2],lu),mul(Q[3],lv)),add(mul(Z[2],u),mul(Z[3],v)));for(int j=0;j<6;j++){m[j][c]=a/pw[j]%3;m[6+j][c]=b/pw[j]%3;}}
 for(int c=0;c<12;c++){int i=c;while(i<12&&!m[i][c])i++;if(i==12)return true;for(int j=c;j<12;j++)swap(m[i][j],m[c][j]);int inv=m[c][c];for(int j=c;j<12;j++)m[c][j]=m[c][j]*inv%3;for(int r=c+1;r<12;r++){int f=m[r][c];if(f)for(int j=c;j<12;j++)m[r][j]=(m[r][j]+6-f*m[c][j])%3;}}return false;}
int main(){init();vector<int>H;for(int z=0;z<K;z++)if(powf(z,27)==z)H.push_back(z);auto b=basis1(H);auto S=topS(b[1],b[2]);set<int> yy;for(auto bp:bottomPlanes()){int p=eval(bp.x,b),p2=eval(bp.y,b),r=mul(p2,iv[p]);yy.insert(project({sub(bp.y[1],mul(r,bp.x[1])),sub(bp.y[2],mul(r,bp.x[2]))}));}assert(yy.size()==13);
 map<int,int> norms;for(int k=1;k<K;k++){int N=powf(k,91);if(N>=3){assert(powf(N,9)==N);norms.emplace(N,k);}}assert(norms.size()==6);uint64_t total=0,wins=0;for(int j:{2,4}){int e=pw[j];set<int> xx;for(V x:S)if(enc(x))xx.insert(project({powf(ng[x[1]],e),powf(x[0],e)}));assert(xx.size()==13);vector<V>X;for(int s:xx)X.push_back(s==K?V{0,1}:V{1,s});int matrices=0;uint64_t trials=0,maxtrials=0;for(int A:H)for(int B:H)for(int C:H)for(int D:H){if((A?A:B?B:C?C:D)!=1)continue;Mat Q={A,B,C,D};if(!determinant(Q))continue;bool ok=true;for(V x:X){V z={add(mul(A,x[0]),mul(B,x[1])),add(mul(C,x[0]),mul(D,x[1]))};int orth=z[1]?mul(ng[z[0]],iv[z[1]]):K;if(yy.count(orth)){ok=false;break;}}if(!ok)continue;matrices++;Mat Qi=inverse(Q);for(auto[N,k]:norms){total++;bool fail=false;uint64_t test=0;for(V x:S){if(fail)break;for(V y:S){if(fail)break;V a=vadd(y,sc(ng[b[1]],x));for(V z:S){V d=vadd(z,sc(ng[b[2]],x));Mat Z={a[0],a[1],d[0],d[1]};Mat B=prod(Qi,Z);for(int&v:B)v=ng[v];Mat R=prod(prod(frob(frob(B,e),e),frob(B,e)),B);int t=add(R[0],R[3]),dt=determinant(R);assert(t<3&&dt<3);test++;if(sub(add(mul(N,N),dt),mul(t,N))==0){assert(singular(Q,Z,k,e));fail=true;break;}}}}
 trials+=test;maxtrials=max(maxtrials,test);if(!fail){wins++;cout<<"WITNESS j="<<j<<" k="<<k<<" Q="<<A<<","<<B<<","<<C<<","<<D<<endl;}}}cout<<"j="<<j<<" projective Q="<<matrices<<" norm classes=6 graph trials="<<trials<<" max="<<maxtrials<<endl;}
 cout<<"TOTAL candidates="<<total<<" wins="<<wins<<endl;
}
