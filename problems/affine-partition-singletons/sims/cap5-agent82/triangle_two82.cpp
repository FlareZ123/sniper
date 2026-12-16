#include "../cap5-agent122/profile_screen122.hpp"

// Complete coordinate enumeration for the cap-five poor-plane case with
// exactly two selected vertices among three nonconcurrent five-secants.
//
// Normalize the three secants to x=0,y=0,z=0. The two selected vertices
// are (0,0,1),(0,1,0); the absent vertex is (1,0,0). The unique point off
// the triangle has all coordinates nonzero, so a diagonal projectivity sends
// it to (1,1,1). The three interior subsets then have sizes 3,4,4.
//
// Swapping y and z sends (A,B,C) to (A^{-1},C,B), so restricting B<=C
// loses no projective configurations (A ranges over every 3-subset).
//
// The two selected vertices have at most 7 directions to the other points:
// their two five-secants contribute two directions and the remaining five
// points contribute at most five. Every interior point lies on one
// five-secant, hence has at most 1+9=10 directions. The off-triangle point
// is treated conservatively when it has 11 directions: its local profile
// is skipped, not rejected, because the c=11 catalogue exclusion is not
// assumed for this exceptional center.

int main(int argc,char**argv){
  prep();
  prepare_screen();

  vector<P> pts{P{0,0,1},P{0,1,0},P{1,1,1}};
  for(int t=1;t<17;t++)pts.push_back(P{0,1,t});
  for(int t=1;t<17;t++)pts.push_back(P{1,0,t});
  for(int t=1;t<17;t++)pts.push_back(P{1,t,0});
  assert(pts.size()==51);

  vector<Mask> three,four;
  for(Mask s=0;s<(1u<<16);s++){
    int n=__builtin_popcount((unsigned)s);
    if(n==3)three.push_back(s);
    if(n==4)four.push_back(s);
  }
  assert(three.size()==560&&four.size()==1820);
  vector<Mask> lists[3]={three,four,four};
  vector<vector<int>> I[3];
  const int base[3]={3,19,35};
  for(int l=0;l<3;l++)for(Mask s:lists[l]){
    vector<int> v;
    for(Mask x=s;x;x&=x-1)v.push_back(base[l]+__builtin_ctz(x));
    I[l].push_back(move(v));
  }

  int D[51][51]{};
  uint64_t B[51]{};
  vector<uint64_t> C[51][3];
  for(int i=0;i<51;i++){
    for(int j=0;j<51;j++)if(i!=j)D[i][j]=slope(quotient(pts[i],pts[j]));
    for(int j=0;j<3;j++)if(i!=j)B[i]+=1ull<<(3*D[i][j]);
    for(int l=0;l<3;l++){
      C[i][l].reserve(I[l].size());
      for(const auto&v:I[l]){
        uint64_t z=0;
        for(int j:v)if(i!=j)z+=1ull<<(3*D[i][j]);
        C[i][l].push_back(z);
      }
    }
  }

  int shard=argc>1?atoi(argv[1]):0;
  int total=argc>2?atoi(argv[2]):1;
  assert(total>=1&&shard>=0&&shard<total);
  int start=(int)(three.size()*1LL*shard/total);
  int end=(int)(three.size()*1LL*(shard+1)/total);
  cerr<<"shard="<<shard<<"/"<<total<<" A-range="<<start<<":"<<end
      <<" B=C-domain="<<four.size()<<"\n";

  uint64_t tested=0,stars=0,off11=0,arc=0;
  for(int a=start;a<end;a++){
    for(int b=0;b<(int)four.size();b++)for(int c=b;c<(int)four.size();c++){
      tested++;
      int ids[14]{0,1,2};
      int n=3;
      for(int j:I[0][a])ids[n++]=j;
      for(int j:I[1][b])ids[n++]=j;
      for(int j:I[2][c])ids[n++]=j;
      assert(n==14);

      array<const View*,14> v{};
      bool ok=true;
      for(int j=2;j<14;j++){
        int i=ids[j];
        uint64_t code=B[i]+C[i][0][a]+C[i][1][b]+C[i][2][c];
        if(j==2){
          int directions=0;
          for(int d=0;d<18;d++)if((code>>(3*d))&7)directions++;
          if(directions==11){off11++;continue;}
        }
        const View&w=lookup(code);
        if(j>=3)assert(w.c<=10);
        if(!w.allowed){ok=false;break;}
        v[j]=&w;
      }
      if(!ok)continue;
      stars++;

      int ds[14][14]{};
      for(int j=2;j<14;j++)if(v[j]&&v[j]->cat)
        for(int k=2;k<14;k++)if(j!=k&&v[k]&&v[k]->cat)
          ds[j][k]=D[ids[j]][ids[k]];
      if(!arc_screen(v,ds))continue;
      arc++;
      for(int j=0;j<14;j++)
        cout<<pts[ids[j]][0]<<' '<<pts[ids[j]][1]<<' '<<pts[ids[j]][2]
            <<(j==13?'\\n':' ');
    }
    cerr<<"A="<<a<<" tested="<<tested<<" stars="<<stars
        <<" off11="<<off11<<" arc="<<arc
        <<" cache="<<viewcache.size()<<"\n";
  }
  cerr<<"FINAL tested="<<tested<<" stars="<<stars<<" off11="<<off11
      <<" arc="<<arc<<" cache="<<viewcache.size()<<"\n";
}
