#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;

using Order = vector<int>;
using Orders = vector<Order>;

int pop(int x) { return __builtin_popcount(static_cast<unsigned>(x)); }
int first(int x) { assert(x); return __builtin_ctz(static_cast<unsigned>(x)); }

vector<int> quartets(int n) {
  vector<int> q;
  for (int a=0;a<n;a++) for (int b=a+1;b<n;b++)
    for (int c=b+1;c<n;c++) for (int d=c+1;d<n;d++)
      q.push_back((1<<a)|(1<<b)|(1<<c)|(1<<d));
  return q;
}
Orders cyclic(int n,int v) {
  Order p; for (int a=0;a<n;a++) if (a!=v) p.push_back(a);
  Orders out;
  do { out.push_back(p); } while (next_permutation(p.begin()+1,p.end()));
  return out;
}
int orient(const Order& p,int q,int v) {
  if (!(q&(1<<v))) return 0;
  int pos[7],j[3],k=0,l=0;
  for (int i=0;i<(int)p.size();i++) pos[p[i]]=i;
  for (int a=0;a<7;a++) if (q&(1<<a)) {
    k += a<v;
    if (a!=v) j[l++]=pos[a];
  }
  assert(l==3);
  return ((((j[0]>j[1])^(j[0]>j[2])^(j[1]>j[2]))^(k&1))<<k);
}
bool odd(int m) { return pop(m)%2; }
bool planar(int m) { return m==0 || m==15; }
int alpha(int m,int k) { return 1-2((((m>>k)&1)^(k&1))); }
int posof(int q,int v) { return pop(q&((1<<v)-1)); }

vector<array<int,5>> fiveSubs(const vector<int>& q) {
  vector<array<int,5>> out;
  for (int s=0;s<64;s++) if (pop(s)==5) {
    array<int,5> a{}; int k=0;
    for (int i=0;i<(int)q.size();i++) if ((q[i]&s)==q[i]) a[k++]=i;
    assert(k==5); out.push_back(a);
  }
  return out;
}

// A118's exact five-set slack: 5 o_Y - 4 k_Y - 2 ell_Y.
int slack5(const int* m,const vector<int>& q) {
  int oi[5],no=0;
  for (int i=0;i<5;i++) if (odd(m[i])) oi[no++]=i;
  assert(no==0 || no==2 || no==4);
  if (no==0) return 0;
  int ell=0;
  for (int i=0;i<no;i++) for (int j=i+1;j<no;j++) {
    int common=q[oi[i]]&q[oi[j]];
    int x=first(q[oi[i]]&~common), y=first(q[oi[j]]&~common);
    assert(pop(common)==3);
    ell += alpha(m[oi[i]],posof(q[oi[i]],x))*alpha(m[oi[j]],posof(q[oi[j]],y));
  }
  int kbad=0;
  if (no==2) {
    int common=q[oi[0]]&q[oi[1]];
    int outs=(q[oi[0]]|q[oi[1]])&~common;
    int x=first(outs),y=first(outs&~(1<<x));
    for (int a=0;a<5;a++) if (common&(1<<a)) {
      int core=common&~(1<<a), qmask=core|(1<<x)|(1<<y), idx=-1;
      for (int i=0;i<5;i++) if (q[i]==qmask) idx=i;
      assert(idx>=0);
      int u=first(core),v=first(core&~(1<<u));
      if (planar(m[idx]) ||
          (((m[idx]>>posof(qmask,u))&1)==((m[idx]>>posof(qmask,v))&1)))
        kbad++;
    }
  }
  return 5*no-4*kbad-2*ell;
}

array<int,6> digits6(int id) {
  array<int,6> a{};
  for (int v=5;v>=0;v--) { a[v]=id%24; id/=24; }
  assert(id==0 && a[0]==0);
  return a;
}

int main() {
  const auto Q=quartets(6);
  vector<Orders> P(6);
  for (int v=0;v<6;v++) P[v]=cyclic(6,v);
  const auto sub=fiveSubs(Q);
  int bits[6][24][15];
  for (int v=0;v<6;v++) for (int j=0;j<24;j++)
    for (int i=0;i<15;i++) bits[v][j][i]=orient(P[v][j],Q[i],v);
  int qi[64]; fill(qi,qi+64,-1);
  for (int i=0;i<15;i++) qi[Q[i]]=i;
  vector<int> triples;
  for (int s=0;s<64;s++) if (pop(s)==3) triples.push_back(s);

  long long total=0, minR[16], counts[16]={};
  fill(minR,minR+16,LLONG_MAX);
  int minRatioNum=INT_MAX,minRatioDen=1;
  for (int id=0;id<24*24*24*24*24;id++) {
    const auto a=digits6(id);
    int m[15]={},o=0;
    for (int i=0;i<15;i++) {
      for (int v=0;v<6;v++) m[i]|=bits[v][a[v]][i];
      o+=odd(m[i]);
    }
    int S=0;
    for (const auto& ss:sub) {
      int m5[5]; vector<int> q5(5);
      for (int j=0;j<5;j++) { m5[j]=m[ss[j]]; q5[j]=Q[ss[j]]; }
      S+=slack5(m5,q5);
    }
    int Qsum=0;
    for (int T:triples) {
      int z=0;
      for (int x=0;x<6;x++) if (!(T&(1<<x))) {
        int q=T|(1<<x), idx=qi[q];
        if (odd(m[idx])) z+=alpha(m[idx],posof(q,x));
      }
      Qsum+=z*z;
    }
    const int R=S+Qsum;
    assert(S>=0 && R>=0);
    counts[o]++; minR[o]=min(minR[o],(long long)R); total++;
    if (o>0 && R*minRatioDen<minRatioNum*o) {
      minRatioNum=R; minRatioDen=o;
    }
    assert(R>=3*o);
  }
  assert(total==7962624);
  assert(minRatioNum==3 && minRatioDen==1);
  cout<<"normalized six-systems: "<<total<<"\n";
  cout<<"exact local inequality: S_6 + sum_T (sum_x alpha_x(T))^2 >= 3 o_6\n";
  for (int o=0;o<16;o++) if (counts[o])
    cout<<"o="<<o<<" count="<<counts[o]<<" minR="<<minR[o]<<"\n";
}
