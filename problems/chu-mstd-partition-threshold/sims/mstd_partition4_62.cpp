// Exact normalized MSTD subset census and canonical four-class search.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U = uint64_t;
using V = __uint128_t;
int pc(U x){ return __builtin_popcountll(x); }
int pc(V x){ return pc(U(x))+pc(U(x>>64)); }
int excess(U a){
  assert(a);
  V s=0; U d=0;
  for(U b=a;b;b&=b-1){
    int i=__builtin_ctzll(b);
    s|=V(a)<<i; d|=a>>i;
  }
  return pc(s)-2*pc(d)+1;
}
void print(U a){
  std::cout<<'{';
  for(U b=a;b;b&=b-1) std::cout<<__builtin_ctzll(b)<<',';
  std::cout<<'}';
}
std::vector<U> allsize(int n,int k){
  std::vector<U> v; U count=0;
  auto dfs=[&](auto&& rec,int i,int q,U a)->void{
    if(!q){
      count++;
      if(excess(a)>0) for(U x=a;x<(1ull<<n);x<<=1) v.push_back(x);
      return;
    }
    for(int j=i;j<=n-q;j++) rec(rec,j+1,q-1,a|(1ull<<j));
  };
  dfs(dfs,1,k-1,1);
  U choose=1;
  for(int i=1;i<k;i++) choose=choose*(n-i)/i;
  assert(count==choose);
  std::sort(v.begin(),v.end());
  assert(std::adjacent_find(v.begin(),v.end())==v.end());
  std::cout<<"n="<<n<<" k="<<k<<" normalized="<<count<<" total MSTD="<<v.size()<<std::endl;
  return v;
}
int main(){
  const int N=39;
  std::vector<std::vector<U>> pool(1+(N-16)/2);
  for(int k=1;k<(int)pool.size();k++){
    pool[k]=allsize(N,k);
    if(k<8) assert(pool[k].empty());
  }
  assert(pool[8].size()==72&&pool[9].size()==446&&pool[10].size()==1674&&pool[11].size()==9658);
  for(int n=32;n<=N;n++){
    U full=(1ull<<n)-1, triples=0, found=0;
    for(int a=8;a<=n/4;a++)
      for(int b=a;b<=(n-a)/3;b++)
        for(int c=b;c<=(n-a-b)/2;c++){
          int d=n-a-b-c;
          for(U A:pool[a]){
            if(A>full) break;
            for(U B:pool[b]){
              if(B>full) break;
              if((A&B)||(a==b&&A>=B)) continue;
              U AB=A|B;
              for(U C:pool[c]){
                if(C>full) break;
                if((AB&C)||(b==c&&B>=C)) continue;
                U D=full^AB^C;
                if(c==d&&C>=D) continue;
                triples++;
                if(excess(D)>0){
                  found++;
                  std::cout<<"n="<<n<<" witness sizes="<<a<<','<<b<<','<<c<<','<<d<<' ';
                  print(A);print(B);print(C);print(D);
                  std::cout<<" E="<<excess(A)<<','<<excess(B)<<','<<excess(C)<<','<<excess(D)<<std::endl;
                }
              }
            }
          }
        }
    const U counts[]={0,0,52,220,1018,4152,16630,57283};
    assert(triples==counts[n-32]);
    assert(found==(n==38?2:0));
    std::cout<<"n="<<n<<" triples="<<triples<<" partitions="<<found<<std::endl;
  }
}
