// Standalone exact census of unordered scalar classes of compatible triples
// of height-two pencils in GF(q^6). Supports q=2,3,4,5,7,8,9.
// Independent of the norm-circle classification: tests the multiplication
// kernel and all projective single-factor contractions literally.
// g++ -O3 -std=c++17 -fopenmp degree6_triple_census.cpp -o census
// OMP_NUM_THREADS=4 ./census 7
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using u64=uint64_t;
struct Field {
  int q,p,e,n,Q,poly,top; vector<int> exp,log,f,fi,coord,rep;
  int add[9][9]{},mul[9][9]{},neg[9]{},inv[9]{};
  Field(int q):q(q){
    p=q==4||q==8?2:q==9?3:q; e=0; for(int a=q;a>1;a/=p){assert(a%p==0);e++;}
    n=6*e; Q=1;for(int i=0;i<n;i++)Q*=p; top=Q/p;
    assert(q==2||q==3||q==4||q==5||q==7||q==8||q==9); exp.resize(2*(Q-1));log.resize(Q);
    // x is a unit whenever the modulus has nonzero constant term. A
    // cycle of all Q-1 nonzero elements certifies the quotient field.
    for(poly=1;poly<Q;poly++)if(poly%p){
      int a=1,k=0;do {exp[k++]=a;a=times_x(a);}while(a!=1&&k<Q-1);
      if(k==Q-1&&a==1)break;
    }assert(poly<Q);
    fill(log.begin(),log.end(),-1);
    for(int i=0;i<Q-1;i++){assert(exp[i]&&log[exp[i]]<0);log[exp[i]]=i;exp[i+Q-1]=exp[i];}
    f.resize(q);fi.assign(Q,-1);f[0]=0;
    for(int i=1;i<q;i++)f[i]=exp[(i-1)*(Q-1)/(q-1)];
    for(int i=0;i<q;i++){assert(fi[f[i]]<0);fi[f[i]]=i;}
    for(int i=0;i<q;i++)for(int j=0;j<q;j++){
      add[i][j]=fi[plus(f[i],f[j])];mul[i][j]=fi[prod(f[i],f[j])];
      assert(add[i][j]>=0&&mul[i][j]>=0);
      if(!add[i][j])neg[i]=j;if(mul[i][j]==1)inv[i]=j;
    }
    coord.assign(Q,-1);vector<int> a{0};int x=1;
    for(int k=0;k<6;k++){
      vector<int> b;for(int j=0;j<q;j++)for(int y:a)b.push_back(plus(y,prod(f[j],x)));
      a.swap(b);x=prod(x,p);
    }assert((int)a.size()==Q);
    for(int i=0;i<Q;i++){assert(coord[a[i]]<0);coord[a[i]]=i;}
    vector<bool> seen(Q);for(int x:f)seen[x]=true;
    for(int r=0;r<Q;r++)if(!seen[r]){
      rep.push_back(r);int cnt=0;
      auto mark=[&](int a){if(!seen[a])seen[a]=true,cnt++;};
      for(int i=1;i<q;i++)for(int j=0;j<q;j++){
        mark(plus(prod(f[i],r),f[j]));
        for(int k=0;k<q;k++)mark(plus(prod(f[i],recip(plus(r,minus(f[k])))),f[j]));
      }
      assert(cnt==(quadratic(r)?q*q-q:q*(q*q-1)));
    }assert((int)rep.size()==q*(q*q+1)+1);
    cerr<<"FIELD q="<<q<<" p="<<p<<" degree="<<n<<" Q="<<Q<<" lower_modulus="<<poly<<" classes="<<rep.size()<<"\n";
  }
  int times_x(int a)const{
    int c=a/top;int b=(a%top)*p;if(!c)return b;if(p==2)return b^poly;
    int r=0,k=1,h=poly;for(int i=0;i<n;i++,k*=p){r+=k*((b%p+p-(c*(h%p))%p)%p);b/=p;h/=p;}return r;
  }
  int plus(int a,int b)const{
    if(p==2)return a^b;int r=0,k=1;for(int i=0;i<n;i++,k*=p){r+=k*((a%p+b%p)%p);a/=p;b/=p;}return r;
  }
  int minus(int a)const{
    if(p==2)return a;int r=0,k=1;for(int i=0;i<n;i++,k*=p){r+=k*((p-a%p)%p);a/=p;}return r;
  }
  int prod(int a,int b)const{return a&&b?exp[log[a]+log[b]]:0;}
  int recip(int a)const{assert(a);return exp[Q-1-log[a]];}
  bool quadratic(int a)const{return a&&log[a]%((Q-1)/(q*q-1))==0;}
  bool anisotropic(const array<int,8>& t)const{
    // Check each contraction mode, including infinity and all finite slopes.
    for(int k=0;k<3;k++){
      int I=1<<((k+1)%3),J=1<<((k+2)%3),K=1<<k;
      int idx[4]={0,I,J,I|J};
      for(int z=0;z<=q;z++){
        int a[4];for(int i=0;i<4;i++)a[i]=z==q?t[idx[i]|K]:add[t[idx[i]]][mul[z][t[idx[i]|K]]];
        if(mul[a[0]][a[3]]==mul[a[1]][a[2]])return false;
      }
    }return true;
  }
  bool good(int a,int b,int c)const{
    int ab=prod(a,b),col[8]={1,a,b,ab,c,prod(a,c),prod(b,c),prod(ab,c)};
    int P[6][6]{},H[6][8]{};bool used[6]{};
    array<int,8> K[2];int nk=0;
    for(int j=0;j<8;j++){
      int v[6],h[8]{},u=coord[col[j]];h[j]=1;
      for(int i=0;i<6;i++)v[i]=u%q,u/=q;
      bool dep=true;
      for(int i=0;i<6;i++)if(v[i]){
        if(!used[i]){
          used[i]=true;int t=inv[v[i]];assert(t);
          for(int k=i;k<6;k++)P[i][k]=mul[t][v[k]];
          for(int k=0;k<8;k++)H[i][k]=mul[t][h[k]];
          dep=false;break;
        }else{
          int t=neg[v[i]];
          for(int k=i;k<6;k++)v[k]=add[v[k]][mul[t][P[i][k]]];
          for(int k=0;k<8;k++)h[k]=add[h[k]][mul[t][H[i][k]]];
        }
      }
      if(dep){if(nk==2)return false;copy(h,h+8,K[nk++].begin());}
    }
    assert(nk==2);
    for(int z=0;z<=q;z++){
      array<int,8> t;for(int k=0;k<8;k++)t[k]=z==q?K[1][k]:add[K[0][k]][mul[z][K[1][k]]];
      if(!anisotropic(t))return false;
    }return true;
  }
};
int main(int argc,char**argv){
  int q=argc>1?atoi(argv[1]):3;Field F(q);int n=F.rep.size();u64 all=0,ordinary=0,withL=0;
  #pragma omp parallel for reduction(+:all,ordinary,withL) schedule(dynamic,1)
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){
    all++;if(F.good(F.rep[i],F.rep[j],F.rep[k])){
      if(F.quadratic(F.rep[i])||F.quadratic(F.rep[j])||F.quadratic(F.rep[k]))withL++;else ordinary++;
    }
  }
  u64 g=gcd(3,q-1),q2=q*q,q3=q2*q,q4=q3*q,q5=q4*q,q6=q5*q,q7=q6*q;
  u64 wantOrd=(q7+17*q5+16*q3+2*g-7*q6-19*q4-12*q2-2)/12;
  u64 wantL=q2*(q2+1)*(q-1)*(q-2)/4;
  assert(all==u64(n)*(n-1)*(n-2)/6);
  cout<<"q="<<q<<" unordered="<<all<<" ordinary="<<ordinary<<" withL="<<withL<<" total="<<ordinary+withL<<" formula="<<wantOrd+wantL<<"\n";
  assert(ordinary==wantOrd&&withL==wantL);
}
