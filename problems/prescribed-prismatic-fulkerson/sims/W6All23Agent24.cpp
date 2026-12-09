#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;

struct Comp { int a,b,c; array<int,17> block; };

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

vector<array<int,3>> findPartitions(const array<int,17>&B){
  array<int,17> R; iota(R.begin(),R.end(),0);
  vector<array<int,3>> out;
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
      for(int i=phase;i<14;i+=2){
        int j=(i+1)%14,req=1-gap[i]%2;
        if(!d.join(w[i],w[j],req)){ok=false;break;}
      }
    }
    if(!ok)continue;
    U X=0,Y=0;
    for(int v=0;v<17;v++)if(W>>v&1){
      auto [r,x]=d.get(v);
      (x?X:Y)|=1u<<v;
    }
    if((X|Y)!=W||(X&Y)||!oddGap(R,X)||!oddGap(B,X)||
       !oddGap(R,Y)||!oddGap(B,Y))continue;
    out.push_back({a,b,c});
  }
  return out;
}

vector<Comp> compositions(){
  vector<Comp> v;
  for(int a=0;a<=17;a+=2)for(int b=0;b<=17-a;b+=2){
    int c=17-a-b;
    if(c<0||c%2!=1)continue;
    Comp q{};q.a=a;q.b=b;q.c=c;
    for(int i=0;i<17;i++)q.block[i]=i<a?0:(i<a+b?1:2);
    v.push_back(q);
  }
  assert(v.size()==45);return v;
}

bool alt(const vector<int>&p){
  if(p.empty()||p.size()%2==0||p.front()!=p.back())return false;
  for(size_t i=1;i<p.size();i++)if(p[i]==p[i-1])return false;
  return true;
}

vector<int> allowed(int rb,int bb,int rp,int bp,const array<int,6>&bw){
  vector<int>out;
  for(int m=0;m<64;m++){
    if(__builtin_popcount((unsigned)m)%2)continue;
    vector<pair<int,int>>rr,br;
    for(int i=0;i<6;i++){
      rr.push_back({i,i%2});
      br.push_back({bw[i],i%2});
    }
    rr.insert(rr.begin()+2*(rb+1),{6,rp});
    br.insert(br.begin()+2*(bb+1),{6,bp});
    vector<int>r,b;
    for(auto [lab,par]:rr)if(lab==6||(m>>lab&1))r.push_back(par);
    for(auto [lab,par]:br)if(lab==6||(m>>lab&1))b.push_back(par);
    if(alt(r)&&alt(b))out.push_back(m);
  }
  return out;
}

struct Tables { bool good[2][36][36][36]{}; };

Tables makeTables(){
  const array<array<int,6>,2> bw={{{0,3,1,4,2,5},{0,2,4,1,3,5}}};
  vector<array<int,3>> assigns;
  for(int m0=0;m0<64;m0++)for(int m1=0;m1<64;m1++){
    int m2=63^(m0|m1);
    if((m0&m1)||__builtin_popcount((unsigned)m0)%2||
       __builtin_popcount((unsigned)m1)%2||
       __builtin_popcount((unsigned)m2)%2)continue;
    assigns.push_back({m0,m1,m2});
  }
  assert(assigns.size()==183);
  Tables T;
  for(int z=0;z<2;z++){
    vector<int>A[36];
    for(int rb=0;rb<3;rb++)for(int bb=0;bb<3;bb++)
      for(int rp=0;rp<2;rp++)for(int bp=0;bp<2;bp++){
        int t=((rb*3+bb)*2+rp)*2+bp;
        A[t]=allowed(rb,bb,rp,bp,bw[z]);
      }
    for(int x=0;x<36;x++)for(int y=0;y<36;y++)for(int q=0;q<36;q++){
      bool ok=false;
      for(auto m:assigns){
        if(find(A[x].begin(),A[x].end(),m[0])!=A[x].end()&&
           find(A[y].begin(),A[y].end(),m[1])!=A[y].end()&&
           find(A[q].begin(),A[q].end(),m[2])!=A[q].end()){
          ok=true;break;
        }
      }
      T.good[z][x][y][q]=ok;
    }
  }
  return T;
}

int typeIndex(int rb,int bb,int rp,int bp){
  return ((rb*3+bb)*2+rp)*2+bp;
}

int main(int argc,char**argv){
  assert(argc==2);
  ifstream in(argv[1]);assert(in);
  vector<array<int,17>> orders;
  array<int,17>B;
  while(in>>B[0]){
    for(int i=1;i<17;i++)assert(bool(in>>B[i]));
    U seen=0;
    for(int x:B){assert(0<=x&&x<17);assert(!(seen>>x&1));seen|=1u<<x;}
    assert(seen==((1u<<17)-1));
    orders.push_back(B);
  }
  assert(!orders.empty());
  cerr<<"orders="<<orders.size()<<"\n";
  auto comps=compositions();auto T=makeTables();
  long long total=0,fail=0,noPart=0;
  long long boundaryFail0=0,boundaryFail1=0;
  long long boundarySuccess0=0,boundarySuccess1=0;
  long long totalTries=0,partSum=0,partMin=1000000,partMax=0,maxTries=0;
  #pragma omp parallel for schedule(dynamic,8) \
    reduction(+:total,fail,noPart,boundaryFail0,boundaryFail1, \
                boundarySuccess0,boundarySuccess1,totalTries,partSum) \
    reduction(min:partMin) reduction(max:partMax,maxTries)
  for(long long idx=0;idx<(long long)orders.size();idx++){
    const auto &blue=orders[idx];
    auto parts=findPartitions(blue);
    if(parts.empty()){noPart++;continue;}
    partSum+=parts.size();
    partMin=min<long long>(partMin,parts.size());
    partMax=max<long long>(partMax,parts.size());
    int posB[17];for(int i=0;i<17;i++)posB[blue[i]]=i;
    long long localMaxTries=0;
    for(int z=0;z<2;z++)for(int ri=0;ri<45;ri++)for(int bi=0;bi<45;bi++){
      bool ok=false;long long localTries=0;
      for(const auto &U:parts){
        localTries++;
        int t[3];
        for(int j=0;j<3;j++){
          int u=U[j];
          int rb=comps[ri].block[u],bb=comps[bi].block[posB[u]];
          int rp=u%2,bp=posB[u]%2;
          t[j]=typeIndex(rb,bb,rp,bp);
        }
        if(T.good[z][t[0]][t[1]][t[2]]){ok=true;break;}
      }
      total++;totalTries+=localTries;
      localMaxTries=max(localMaxTries,localTries);
      if(ok){
        if(z==0)boundarySuccess0++;else boundarySuccess1++;
      }else{
        fail++;
        if(z==0)boundaryFail0++;else boundaryFail1++;
      }
    }
    maxTries=max(maxTries,localMaxTries);
  }
  cout<<"orders "<<orders.size()<<" total "<<total<<" fail "<<fail
      <<" noPart "<<noPart<<"\n";
  cout<<"partitions min "<<partMin<<" max "<<partMax
      <<" mean "<<double(partSum)/orders.size()
      <<" total witness tries "<<totalTries
      <<" mean tries "<<double(totalTries)/total
      <<" max tries per order "<<maxTries<<"\n";
  cout<<"boundary 0 success "<<boundarySuccess0<<" fail "<<boundaryFail0<<"\n";
  cout<<"boundary 1 success "<<boundarySuccess1<<" fail "<<boundaryFail1<<"\n";
  if(fail!=0||noPart!=0||total!=(long long)orders.size()*4050)return 1;
  return 0;
}
