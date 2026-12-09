#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;
struct DSU {
  int p[17],sz[17],x[17];
  DSU(){iota(p,p+17,0);fill(sz,sz+17,1);fill(x,x+17,0);}
  pair<int,int> get(int a){
    if(p[a]==a)return {a,0};
    auto [r,v]=get(p[a]);x[a]^=v;p[a]=r;return {r,x[a]};
  }
  bool join(int a,int b,int z){
    auto [i,u]=get(a);auto [j,v]=get(b);
    if(i==j)return (u^v)==z;
    if(sz[i]>sz[j])swap(i,j);
    p[i]=j;x[i]=u^v^z;sz[j]+=sz[i];return true;
  }
};
bool oddGap(const array<int,17>&o,U mask){
  int first=-1,last=-1;
  for(int i=0;i<17;i++)if(mask>>o[i]&1){
    if(first<0)first=i;
    else if((i-last)%2==0)return false;
    last=i;
  }
  return first>=0&&(17+first-last)%2==1;
}
struct Cert { array<int,3> U; U X,Y; };
optional<Cert> findCert(const array<int,17>&B){
  array<int,17>R;iota(R.begin(),R.end(),0);
  for(int a=0;a<17;a++)for(int b=a+1;b<17;b++)for(int c=b+1;c<17;c++){
    U W=((1u<<17)-1)^((1u<<a)|(1u<<b)|(1u<<c));
    DSU d;bool ok=true;
    for(int layer=0;layer<2&&ok;layer++){
      const array<int,17>&O=layer?B:R;
      int w[14],p[14],k=0;
      for(int i=0;i<17;i++)if(W>>O[i]&1){w[k]=O[i];p[k++]=i;}
      if(k!=14){ok=false;break;}
      int phase=-1,gap[14];
      for(int i=0;i<14;i++){
        gap[i]=(p[(i+1)%14]-p[i]+17)%17;
        if(gap[i]%2==0){
          if(phase>=0&&phase!=(i%2)){ok=false;break;}
          phase=i%2;
        }
      }
      if(!ok||phase<0){ok=false;break;}
      for(int i=phase;i<14;i+=2)
        if(!d.join(w[i],w[(i+1)%14],1-gap[i]%2)){ok=false;break;}
    }
    if(!ok)continue;
    U X=0,Y=0;
    for(int v=0;v<17;v++)if(W>>v&1){
      auto [r,x]=d.get(v);(x?X:Y)|=1u<<v;
    }
    if((X|Y)!=W||(X&Y)||!oddGap(R,X)||!oddGap(B,X)||
       !oddGap(R,Y)||!oddGap(B,Y))continue;
    return Cert{{a,b,c},X,Y};
  }
  return nullopt;
}
int main(int argc,char**argv){
  assert(argc==3);
  ifstream in(argv[1]);assert(in);
  ofstream out(argv[2]);assert(out);
  array<int,17>B;long long n=0,fail=0;
  while(in>>B[0]){
    for(int i=1;i<17;i++)assert(bool(in>>B[i]));
    auto c=findCert(B);
    if(!c){fail++;continue;}
    for(int x:B)out<<x<<' ';
    for(int x:c->U)out<<x<<' ';
    out<<c->X<<' '<<c->Y<<'\n';
    n++;
  }
  cerr<<"certificates="<<n<<" missing="<<fail<<"\n";
  return fail?1:0;
}
