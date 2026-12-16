// Exact finite greedy B_h prefixes, h=1..312; Agent 80, 2026-12-07.
// g++ -O3 -std=c++17 scan80.cpp -o scan80 && ./scan80
// Proposed fifth/sixth values are only search hints; every prefix is certified.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <utility>
#include <vector>
using I = std::int64_t;
using Vec = std::array<int,6>;
struct Witness { int q; Vec c; };
struct Box { Vec lo{},hi{}; };
static void require(bool b,const char* why){if(!b)throw std::runtime_error(why);}
static int pos(int a){return std::max(0,a);}
static I floorDiv(I a,I b){require(b>0,"division by nonpositive weight");return a/b-(a%b<0);}

class Certificate {
  int h,m,top=0; I R=0;
  std::vector<I> w; // ascending, w[0]=1
  Vec maxd{};
  std::vector<Vec> rows;
  std::vector<Witness> witnesses;
  Box hole;

  // Search hints only. Soundness never needs these carry ranges complete.
  void generate(int q,int j,Vec c){
    if(j>=1){
      int low=j==m-1?-q:-6, high=j==m-1?4:6;
      for(int s=low;s<=high;++s){
        Vec d=c;
        for(int i=0;i<m;++i)d[i]+=s*rows[j-1][i];
        int a=d[j]+(j==m-1?q*top:0),b=d[j]+q*(j==m-1?top:maxd[j]);
        if(a<=h&&b>=-(h-q))generate(q,j-1,d);
      }
      return;
    }
    int P=pos(q*top+c[m-1]),N=pos(-q*top-c[m-1]);
    for(int j=0;j<m-1;++j){P+=pos(c[j]);N+=pos(-c[j]-q*maxd[j]);}
    if(P<=h&&N<=h-q){
      I dot=0;for(int j=0;j<m;++j)dot+=I(c[j])*w[j];
      require(1<=q&&q<=h&&c[m-1]>=-q&&dot==0,"invalid witness hint");
      witnesses.push_back({q,c});
    }
  }
  void prepare(int t,I r){
    require(t>=1&&r>=0&&r<w.back(),"invalid layer");
    top=t;R=r;rows.clear();witnesses.clear();
    for(int i=0;i<m-1;++i){
      maxd[i]=int((w[i+1]-1)/w[i]);
      Vec c{};c[i+1]=1;I x=w[i+1];
      for(int j=i;j>=0;--j){c[j]=-int(x/w[j]);x%=w[j];}
      require(x==0,"nonzero remainder at weight one");rows.push_back(c);
    }
    for(int q=1;q<=std::min(h,3);++q)generate(q,m-1,{});
  }
  bool invalid(const Box& b)const{
    I s=0;
    for(int j=0;j<m-1;++j){s+=w[j]*b.lo[j];if(s>=w[j+1])return true;}
    return s>R;
  }
  // Every true return covers every canonical tuple in this box. The two
  // budget maxima occur at opposite corners since q>0.
  bool cover(Box b,const std::vector<int>& ids){
    if(invalid(b))return true;
    std::vector<int> possible;
    for(int k:ids){
      const auto& a=witnesses[k];
      int pmin=pos(a.q*top+a.c[m-1]),nmin=pos(-a.q*top-a.c[m-1]);
      int pmax=pmin,nmax=nmin;
      for(int j=0;j<m-1;++j){
        int x=a.q*b.lo[j]+a.c[j],y=a.q*b.hi[j]+a.c[j];
        pmin+=pos(x);pmax+=pos(y);nmin+=pos(-y);nmax+=pos(-x);
      }
      if(pmax<=h&&nmax<=h-a.q)return true;
      if(pmin<=h&&nmin<=h-a.q)possible.push_back(k);
    }
    if(possible.empty()){hole=b;return false;}
    int i=-1,span=0;
    for(int j=0;j<m-1;++j)if(b.hi[j]-b.lo[j]>span){i=j;span=b.hi[j]-b.lo[j];}
    if(i<0){hole=b;return false;}
    int mid=(b.lo[i]+b.hi[i])/2;Box a=b;a.hi[i]=mid;b.lo[i]=mid+1;
    return cover(a,possible)&&cover(b,possible);
  }
  // Exhaustive signed representation search, not a heuristic carry search.
  bool rep(int i,I z,int P,int N)const{
    if(P<0||N<0)return false;
    if(i==0)return -N<=z&&z<=P;
    I a=w[i],b=w[i-1];
    if(z>I(P)*a||z< -I(N)*a)return false;
    I l=std::max<I>(-N,-floorDiv(I(P)*b-z,a));
    I u=std::min<I>(P,floorDiv(z+I(N)*b,a));
    for(I e=l;e<=u;++e)if(rep(i-1,z-a*e,P-int(std::max<I>(0,e)),N-int(std::max<I>(0,-e))))return true;
    return false;
  }
  bool layer(int t,I r){
    prepare(t,r);Box b;for(int j=0;j<m-1;++j)b.hi[j]=maxd[j];
    std::vector<int> ids(witnesses.size());std::iota(ids.begin(),ids.end(),0);
    return cover(b,ids);
  }
  I holePoint()const{I x=I(top)*w.back();for(int j=0;j<m-1;++j)x+=w[j]*hole.lo[j];return x;}
public:
  Certificate(int H,std::vector<I> W):h(H),m(int(W.size())),w(std::move(W)){
    require(1<=h&&h<=312&&1<=m&&m<=6&&w[0]==1,"outside certified input range");
    require(w.back()<=600000000000LL,"weight bound for exact machine arithmetic");
    for(int i=1;i<m;++i){require(w[i-1]<w[i],"weights not increasing");require((w[i]-1)/w[i-1]<=313,"digit bound for exact machine arithmetic");}
  }
  bool forbidden(I x)const{
    require(0<x&&x<=(I(h)+1)*w.back(),"target outside arithmetic range");
    for(int q=1;q<=h&&I(q)*x<=I(h)*w.back();++q)if(rep(m-1,I(q)*x,h,h-q))return true;
    return false;
  }
  void certify(I x){
    require(w.back()<x&&!forbidden(x),"target forbidden or not increasing");
    int t=int(x/w.back());I r=x%w.back();
    // For 1<=d_top<=t-1, the witness at t-1 remains valid: its top
    // coefficient stays nonnegative (c_top>=-q) and only decreases.
    if(t>1)require(layer(t-1,w.back()-1),"previous layer not covered");
    if(r>0)require(layer(t,r-1),"target prefix not covered");
  }
  I next(){
    // Binary search only proposes a target. certify independently validates
    // every integer before it and excludes all collisions at the target.
    int a=1,b=h+1;
    while(a<b){int mid=(a+b)/2;if(layer(mid,w.back()-1))a=mid+1;else b=mid;}
    int t=a;I l=0,r=w.back()-1;
    while(l<r){I mid=(l+r)/2;if(layer(t,mid))l=mid+1;else{
      I x=holePoint();require(!forbidden(x),"incomplete search hints at hole");r=std::min(mid,x-I(t)*w.back());
    }}
    I x=I(t)*w.back()+l;certify(x);return x;
  }
};

static std::vector<I> hints(I h){
  static const I sixth[29]={6,30,124,368,926,2214,4181,8043,13818,23614,34825,54011,84026,109870,156474,217790,304910,376260,510220,667130,794873,1008048,1302947,1629264,1916949,2361150,2859694,3467661,3989744};
  static const int fifth[6][4]={{5,8,7,6},{5,7,7,9},{4,10,6,4},{7,5,9,3},{6,6,8,8},{6,6,8,6}};
  static const int A[5][5]={{16,6,7,23,1},{16,8,6,18,24},{16,6,1,7,23},{16,6,7,23,7},{16,6,1,23,7}};
  static const int B[30][6]={{0,0,-1,0,1,2},{1,0,0,1,1,2},{2,1,0,1,0,3},{3,1,0,0,3,1},{0,2,0,0,4,3},{1,2,1,2,3,5},{2,3,1,1,1,6},{3,4,0,2,6,2},{2,4,2,1,1,7},{3,4,1,2,8,2},{0,5,1,2,9,3},{1,5,3,3,7,10},{0,6,2,3,10,2},{4,7,2,1,10,4},{2,7,3,1,3,12},{1,7,4,4,9,13},{0,8,3,3,13,3},{3,9,2,4,14,4},{2,9,4,1,4,15},{3,10,3,5,15,5},{2,11,3,2,4,17},{1,10,6,5,13,18},{0,11,4,5,18,3},{3,12,4,5,18,6},{2,13,4,2,5,20},{4,13,5,1,19,7},{2,14,5,1,6,21},{3,14,4,6,22,6},{0,15,4,6,23,4},{3,15,5,7,23,7}};
  std::vector<I> v{1,h+1,h*h+h+1,((h+3)/2)*h*h+(3*h+2)/2};auto c=fifth[h%6];
  v.push_back(h==4?153:(2*h*h*h*h+c[0]*h*h*h+c[1]*h*h+c[2]*h+c[3])/6);
  I x=0;if(h<30)x=sixth[h-1];else{int r=int(h%30),n=int(h/30),t=B[r][0];for(int i=0;i<5;++i)x+=(n*A[t][i]+B[r][i+1])*v[4-i];}
  v.push_back(x);return v;
}
int main(){
  std::vector<I> prev;std::vector<int> reversals;
  for(int h=1;h<=312;++h){
    auto w=hints(h);
    for(int m=1;m<=5;++m)Certificate(h,{w.begin(),w.begin()+m}).certify(w[m]);
    w.push_back(Certificate(h,w).next());
    if(!prev.empty()){
      for(int i=1;i<6;++i)require(prev[i]<w[i],"unexpected nonincrease at index 2..6");
      require(prev[6]!=w[6],"unexpected equality at index 7");
      if(prev[6]>w[6])reversals.push_back(h-1);
    }
    if(h==245)require(w[6]==14981306408989LL,"h245 mismatch");
    if(h==246)require(w[6]==14962890868513LL,"h246 mismatch");
    if(h==311)require(w[6]==62232351390997LL,"h311 mismatch");
    if(h==312)require(w[6]==61641902683550LL,"h312 mismatch");
    std::cout<<h;for(I x:w)std::cout<<' '<<x;std::cout<<'\n';prev=std::move(w);
  }
  require(reversals==std::vector<int>{245,251,261,271,281,285,291,301,305,311},"reversal set mismatch");
  std::cerr<<"PASS: 312 exact seven-term prefixes; first reversal at h=245\n";
}
