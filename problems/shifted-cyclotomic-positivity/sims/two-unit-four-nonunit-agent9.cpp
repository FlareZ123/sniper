// Exact bounded replay of the unbounded two-unit / four-nonunit theorem.
// C++17; default C <= 1500; coefficients are signed __int128.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using I = __int128_t;
using LL = long long;
using V = vector<int>;

bool regular(int C, const V& w) {
  for (int a : w) for (int t = 1; t*t <= a; ++t) if (a%t == 0) {
    for (int r : {t,a/t}) {
      int d=0,n=0;
      for(int b:w){d+=b%r==0;n+=(C-b)%r==0;}
      if(n<d)return false;
    }
  }
  return true;
}
vector<bool> reach(int C,const V& w){
  vector<bool>b(C+1,false);b[0]=true;
  for(int a:w)for(int i=a;i<=C;++i)b[i]=b[i]||b[i-a];
  return b;
}
vector<I> coeffs(int C,const V& w){
  int degree=int(w.size())*C-2*accumulate(w.begin(),w.end(),0);
  assert(degree>=0);int T=degree/2;
  vector<I>a(T+1,0);a[0]=1;
  for(int x:w)for(int i=x;i<=T;++i)a[i]+=a[i-x];
  for(int x:w)for(int i=T;i>=C-x;--i)a[i]-=a[i-(C-x)];
  for(I x:a)assert(x>=0);
  return a;
}
// Check the truncated all-divisor expansion against direct coefficients.
LL check_expansion(int C,int m,const V& w,int d=0){
  const int M=C-1;
  V full=w;full.insert(full.end(),m,1);if(d)full.push_back(d);
  assert(regular(C,full));auto a=coeffs(C,full);int T=int(a.size())-1;
  auto box=[&](vector<I>& f,int steps,int weight){
    assert(steps>=1);vector<I>g(T+1,0);
    for(int i=0;i<=T;++i)g[i]=(i>=weight?g[i-weight]:0)+f[i]
        -(i>=steps*weight?f[i-steps*weight]:0);
    f.swap(g);
  };
  vector<I>sum(T+1,0);
  for(int mask=0;mask<(1<<w.size());++mask){
    int tails=__builtin_popcount(unsigned(mask)),shift=0;
    for(int j=0;j<int(w.size());++j)if(mask>>j&1)shift+=M-w[j];
    if(tails>m){assert(shift>T);continue;}
    if(shift>T)continue;
    vector<I>f(T+1,0);f[shift]=1;
    for(int j=0;j<int(w.size());++j){
      int x=w[j];assert(M%x==0);box(f,M/x-(mask>>j&1?0:1),x);
    }
    for(int j=tails;j<m;++j)box(f,M,1);
    if(d){assert(C%d==0);box(f,C/d-1,d);}
    for(int i=0;i<=T;++i)sum[i]+=f[i];
  }
  assert(a==sum);return T+1;
}
int main(int argc,char**argv){
  int lim=argc>1?atoi(argv[1]):1500;
  // At this limit the coefficient magnitudes are bounded by
  // 2^7 binomial(7006,6) < 2^127 (we use only <=7 weights).
  assert(4<=lim&&lim<=2000);
  map<string,LL>branch;
  LL candidates=0,pairs=0,triples=0,quads=0,checks=0,expchecks=0;
  for(int C=5;C<=lim;++C){
    int M=C-1,hi=(C-1)/2;
    // Deficient-pair normal form. h-c>=a+b and g divides h-c.
    for(int a=2;a<=hi;++a)for(int b=a+1;b<=hi;++b){
      int g=gcd(a,b);if(g==1||b%a==0)continue;
      int L=lcm(a,b),c=C-L;
      if(c<2||c>hi||C%g==0||M%g==0||c+a+b>hi)continue;
      auto S=reach(C,{a,b});
      for(int h=c+a+b;h<=hi;h+=g){
        int N=C-h,D=C-a,E=C-b;
        if(S[N]||S[D]||S[E]||S[M])continue;
        ++candidates;V four={a,b,c,h},w={1,1,a,b,c,h};
        if(!regular(C,w))continue;
        ++pairs;checks+=coeffs(C,w).size();assert(S[L]);
        if(regular(C,four)){++branch["pair: regular four-core"];continue;}
        assert(gcd(g,c)==1&&L%h!=0);
        bool cm=M%c==0,hm=M%h==0;
        if(cm&&hm){++branch["pair: both M"];continue;}
        if(hm){
          if(D%c==0||E%c==0)++branch["pair: h M, c internal"];
          else{assert(L%c==0||N%c==0);++branch["pair: h M, c L or N"];}
          continue;
        }
        if(cm){
          if(D%h==0||E%h==0)++branch["pair: c M, h internal"];
          else{assert(N%h==0&&(N/h)%g==0);++branch["pair: c M, h N"];}
          continue;
        }
        int T=0,W=0;
        if(D%c==0&&D%h==0){T=D;W=E;}
        if(E%c==0&&E%h==0){T=E;W=D;}
        assert(T>0);int s=gcd(c,h),J=lcm(c,h);assert(J<=T);
        int U=W%s==0?W:(M%s==0?M:0);
        assert(U>J-c-h&&U%s==0&&reach(C,{c,h})[U]);
        ++branch[U==M?"pair: shared internal + M":"pair: shared internal + other internal"];
      }
    }
    // Triple witnesses with two units: all three insiders divide M.
    V divs;for(int a=2;a<=hi;++a)if(M%a==0)divs.push_back(a);
    for(int a:divs)for(int b:divs)if(a<=b)for(int c:divs)if(b<=c){
      auto S=reach(C,{a,b,c});if(S[C])continue;
      if(regular(C,{1,1,a,b,c})){
        ++branch["triple: five weights"];
        expchecks+=check_expansion(C,2,{a,b,c});
      }
      for(int d=2;d<=hi;++d){
        if(S[C-d])continue;
        V w={1,1,a,b,c,d};if(!regular(C,w))continue;
        ++triples;checks+=coeffs(C,w).size();
        if(M%d==0){++branch["triple: d M"];expchecks+=check_expansion(C,2,{a,b,c,d});}
        else if(C%d==0){++branch["triple: d C"];expchecks+=check_expansion(C,2,{a,b,c},d);}
        else{
          int x=0,y=0,z=0;
          if((C-a)%d==0){x=a;y=b;z=c;}
          else if((C-b)%d==0){x=b;y=a;z=c;}
          else if((C-c)%d==0){x=c;y=a;z=b;}
          assert(x>0);
          V den={1,1,x,y,z},num={M,M,C-y,C-z,C-d};
          for(int e=1;e<=hi;++e){int nd=0,nn=0;for(int u:den)nd+=u%e==0;for(int u:num)nn+=u%e==0;assert(nn>=nd);}
          ++branch["triple: d internal"];
        }
      }
    }
    // A minimal quadruple with <=4 nonunits has exactly three units.
    for(int a:divs)for(int b:divs)if(a<=b)for(int c:divs)if(b<=c)for(int d:divs)if(c<=d){
      V w={1,1,1,a,b,c,d};if(!regular(C,w))continue;
      if(reach(C,{a,b,c,d})[C])continue;
      ++quads;expchecks+=check_expansion(C,3,{a,b,c,d});
    }
  }
  cout<<"C <= "<<lim<<"; strict normal forms; distinguished witnesses, not distinct systems\n";
  cout<<"pair candidates: "<<candidates<<"\nregular pair witnesses: "<<pairs<<"\nregular six-weight triple witnesses: "<<triples<<"\nregular seven-weight quadruple witnesses: "<<quads<<"\n";
  for(auto [s,n]:branch)cout<<s<<": "<<n<<"\n";
  cout<<"nonnegativity coefficients checked: "<<checks<<"\nexact truncated-expansion comparisons: "<<expchecks<<"\n";
}
