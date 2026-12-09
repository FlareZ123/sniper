// Exact finite-field diagnostic for the balanced-involution tensor lemma.
// Checks n=6, char(F)=3, so char(F) divides n. Not a proof over infinite fields.
#include <bits/stdc++.h>
using namespace std;
static const int p=3,n=6,d=n*n-1,D=d*d;
using Vec=vector<int>;
int inv3(int x){return x==1?1:2;}
Vec mmul(const Vec&A,const Vec&B,int r,int k,int c){
  Vec C(r*c,0);
  for(int i=0;i<r;i++)for(int t=0;t<k;t++)if(A[i*k+t])
    for(int j=0;j<c;j++)C[i*c+j]=(C[i*c+j]+A[i*k+t]*B[t*c+j])%p;
  return C;
}
Vec inverse(const Vec&A){
  Vec u(n*2*n,0);
  for(int i=0;i<n;i++)for(int j=0;j<n;j++){u[i*2*n+j]=A[i*n+j];u[i*2*n+n+j]=(i==j);}
  for(int c=0;c<n;c++){
    int r=c;while(r<n&&u[r*2*n+c]==0)r++;
    if(r==n)throw runtime_error("singular");
    for(int j=0;j<2*n;j++)swap(u[c*2*n+j],u[r*2*n+j]);
    int z=inv3(u[c*2*n+c]);for(int j=0;j<2*n;j++)u[c*2*n+j]=u[c*2*n+j]*z%p;
    for(int i=0;i<n;i++)if(i!=c){int q=u[i*2*n+c];if(q)for(int j=0;j<2*n;j++)u[i*2*n+j]=(u[i*2*n+j]-q*u[c*2*n+j]+3*p)%p;}
  }
  Vec B(n*n);for(int i=0;i<n;i++)for(int j=0;j<n;j++)B[i*n+j]=u[i*2*n+n+j];return B;
}
Vec coords(const Vec&A){
  Vec c(d,0);int k=0;
  for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j)c[k++]=A[i*n+j];
  for(int i=0;i<n-1;i++)c[k++]=A[i*n+i];return c;
}
vector<vector<pair<int,int>>> sparseRows(const Vec&R){
  vector<vector<pair<int,int>>> S(d);
  for(int i=0;i<d;i++)for(int j=0;j<d;j++)if(R[i*d+j])S[i].push_back({j,R[i*d+j]});
  return S;
}
Vec tensorConj(const Vec&v,const vector<vector<pair<int,int>>>&S){
  Vec A(D,0),C(D,0);
  for(int i=0;i<d;i++)for(auto [k,a]:S[i])for(int j=0;j<d;j++)if(v[k*d+j])A[i*d+j]=(A[i*d+j]+a*v[k*d+j])%p;
  for(int i=0;i<d;i++)for(int j=0;j<d;j++){int z=0;for(auto [k,b]:S[j])if(A[i*d+k])z=(z+A[i*d+k]*b)%p;C[i*d+j]=z;}
  return C;
}
int main(){
  vector<Vec>B;
  for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j){Vec A(n*n,0);A[i*n+j]=1;B.push_back(A);}
  for(int i=0;i<n-1;i++){Vec A(n*n,0);A[i*n+i]=1;A[(n-1)*n+n-1]=2;B.push_back(A);}
  if((int)B.size()!=d)return 2;
  vector<vector<vector<pair<int,int>>>> G;
  for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j){
    Vec g(n*n,0);for(int k=0;k<n;k++)g[k*n+k]=1;g[i*n+j]=1;
    Vec gi=inverse(g),R(d*d,0);
    for(int b=0;b<d;b++){Vec A=mmul(mmul(g,B[b],n,n,n),gi,n,n,n),c=coords(A);for(int a=0;a<d;a++)R[a*d+b]=c[a];}
    G.push_back(sparseRows(R));
  }
  {Vec g(n*n,0);for(int k=0;k<n;k++)g[k*n+k]=1;g[0]=2;Vec gi=inverse(g),R(d*d,0);
   for(int b=0;b<d;b++){Vec A=mmul(mmul(g,B[b],n,n,n),gi,n,n,n),c=coords(A);for(int a=0;a<d;a++)R[a*d+b]=c[a];}
   G.push_back(sparseRows(R));}
  vector<int> piv(D,-1);vector<Vec> U;U.reserve(D);
  auto ins=[&](Vec v){for(int c=0;c<D;c++)if(v[c]){if(piv[c]>=0){int q=v[c];const Vec&r=U[piv[c]];for(int j=c;j<D;j++)if(r[j])v[j]=(v[j]-q*r[j]+3*p)%p;}
    else{int z=inv3(v[c]);for(int j=c;j<D;j++)v[j]=v[j]*z%p;piv[c]=(int)U.size();U.push_back(move(v));return;}}};
  Vec X(n*n,0);for(int i=0;i<n/2;i++)X[i*n+i]=1;for(int i=n/2;i<n;i++)X[i*n+i]=2;Vec x=coords(X);
  for(int i=0;i<n;i++)for(int j=0;j<n;j++)if((i<n/2)!=(j<n/2)){
    Vec Y(n*n,0);Y[i*n+j]=1;Vec y=coords(Y),xy(D,0),yx(D,0);
    for(int a=0;a<d;a++)for(int b=0;b<d;b++){xy[a*d+b]=x[a]*y[b]%p;yx[a*d+b]=y[a]*x[b]%p;}
    ins(move(xy));ins(move(yx));
  }
  size_t h=0;while(h<U.size()){Vec v=U[h++];for(const auto&S:G)ins(tensorConj(v,S));}
  vector<Vec> J;J.reserve(D);
  for(int a=0;a<d;a++)for(int b=0;b<d;b++){Vec AB=mmul(B[a],B[b],n,n,n),BA=mmul(B[b],B[a],n,n,n),z(n*n,0);for(int q=0;q<n*n;q++)z[q]=(AB[q]+BA[q])%p;J.push_back(move(z));}
  vector<int> jp(n*n,-1);vector<Vec> jr;
  auto jins=[&](Vec v){for(int c=0;c<n*n;c++)if(v[c]){if(jp[c]>=0){int q=v[c];const Vec&r=jr[jp[c]];for(int j=c;j<n*n;j++)if(r[j])v[j]=(v[j]-q*r[j]+3*p)%p;}
    else{int z=inv3(v[c]);for(int j=c;j<n*n;j++)v[j]=v[j]*z%p;jp[c]=(int)jr.size();jr.push_back(move(v));return;}}};
  for(const Vec&v:J)jins(v);
  bool ok=true;for(const Vec&v:U){Vec z(n*n,0);for(int q=0;q<n*n;q++)for(int t=0;t<D;t++)if(J[t][q]&&v[t])z[q]=(z[q]+J[t][q]*v[t])%p;if(any_of(z.begin(),z.end(),[](int a){return a!=0;})){ok=false;break;}}
  int kd=D-(int)jr.size();
  cout<<"char=3 n=6 U_dimension="<<U.size()<<" Jordan_rank="<<jr.size()<<" kernel_dimension="<<kd<<" all_U_in_kernel="<<(ok?"true":"false")<<" GL_generators="<<G.size()<<"\\n";
  if(!ok||U.size()!=(size_t)kd||jr.size()!=n*n)return 3;return 0;
}
