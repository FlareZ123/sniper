// Independent enumeration of 2-spaces in alternating forms via GL_n orbits.
// Supports prime q and q=4. All space representations are unique RREF pairs.
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <unordered_set>
#include <vector>
using U=uint64_t;
struct Field {
  int q; explicit Field(int q):q(q){}
  int add(int a,int b)const{return q==4?a^b:(a+b)%q;}
  int neg(int a)const{return q==4?a:(q-a)%q;}
  int mul(int a,int b)const {if(q!=4)return a*b%q;int x=0;while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&4)a^=7;}return x;}
  int inv(int a)const{for(int b=1;b<q;b++)if(mul(a,b)==1)return b;abort();}
  int primitive()const{for(int a=1;a<q;a++){int b=a,t=1;while(b!=1){b=mul(b,a);t++;}if(t==q-1)return a;}abort();}
};
struct Census {
  int n,N,q;Field f;std::vector<U> Q; std::vector<std::pair<int,int>> pairs;
  std::vector<std::vector<U>> trans;std::unordered_set<U> remaining;
  Census(int n,int q):n(n),N(n*(n-1)/2),q(q),f(q),Q(N+1,1){
    for(int i=1;i<=N;i++)Q[i]=Q[i-1]*q;
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)pairs.emplace_back(i,j);
    // Congruence by cyclic permutation, elementary shear and diagonal primitive scaling.
    for(int kind=0;kind<3;kind++){
      std::vector<std::vector<int>> M(n,std::vector<int>(n));
      for(int i=0;i<n;i++)M[kind==0?(i+1)%n:i][i]=1;
      if(kind==1)M[1][0]=1;
      if(kind==2)M[0][0]=f.primitive();
      std::vector<U> v(Q[N]);
      for(U x=0;x<Q[N];x++){
        std::vector<std::vector<int>> A(n,std::vector<int>(n));
        U y=x;
        for(auto [i,j]:pairs){A[i][j]=y%q;A[j][i]=f.neg(y%q);y/=q;}
        U z=0;int k=0;
        for(auto [i,j]:pairs){int a=0;for(int u=0;u<n;u++)for(int w=0;w<n;w++)a=f.add(a,f.mul(f.mul(M[u][i],A[u][w]),M[w][j]));z+=Q[k++]*a;}
        v[x]=z;
      }
      trans.push_back(std::move(v));
    }
  }
  U canonical(U x,U y)const{
    std::vector<int>a(N),b(N);for(int i=0;i<N;i++){a[i]=x%q;b[i]=y%q;x/=q;y/=q;}
    int i=0;while(a[i]==0&&b[i]==0)i++;if(a[i]==0)std::swap(a,b);
    int u=f.inv(a[i]);for(int &v:a)v=f.mul(v,u);
    u=b[i];for(int k=0;k<N;k++)b[k]=f.add(b[k],f.neg(f.mul(u,a[k])));
    int j=i+1;while(j<N&&b[j]==0)j++;assert(j<N);
    u=f.inv(b[j]);for(int &v:b)v=f.mul(v,u);
    u=a[j];for(int k=0;k<N;k++)a[k]=f.add(a[k],f.neg(f.mul(u,b[k])));
    U A=0,B=0;for(int k=0;k<N;k++){A+=Q[k]*a[k];B+=Q[k]*b[k];}return A*Q[N]+B;
  }
  void generate(){
    for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){
      std::vector<std::pair<int,U>>free;
      for(int k=i+1;k<N;k++)if(k!=j)free.emplace_back(0,Q[k]);
      for(int k=j+1;k<N;k++)free.emplace_back(1,Q[k]);
      std::function<void(int,U,U)> gen=[&](int k,U a,U b){if(k==(int)free.size()){remaining.insert(a*Q[N]+b);return;}
        auto [row,p]=free[k];for(int c=0;c<q;c++)gen(k+1,a+(row==0?c*p:0),b+(row==1?c*p:0));};
      gen(0,Q[i],Q[j]);
    }
  }
  void run(){generate(); U total=remaining.size(); assert(total==(Q[N]-1)*(Q[N]/q-1)/((U)(q*q-1)*(q-1)));
    U orbits=0;while(!remaining.empty()){
      U s=*remaining.begin();remaining.erase(s);std::vector<U>queue{s};orbits++;
      for(size_t k=0;k<queue.size();k++){U x=queue[k]/Q[N],y=queue[k]%Q[N];
        for(const auto&v:trans){U z=canonical(v[x],v[y]);if(remaining.erase(z))queue.push_back(z);}
      }
    }
    std::cout<<q<<" "<<n<<" "<<total<<" "<<orbits<<"\n";
  }
};
int main(){for(auto [q,n]:std::vector<std::pair<int,int>>{{2,3},{2,4},{2,5},{3,3},{3,4},{4,3},{4,4},{5,3},{5,4}})Census(n,q).run();}
