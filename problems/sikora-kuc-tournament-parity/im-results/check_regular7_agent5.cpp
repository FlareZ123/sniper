// Reuse exact enumeration and flag coefficient routines of the carousel checker.
#define main carousel_checker_main
#include "check_carousel7_agent5.cpp"
#undef main
int main(int argc,char**argv){try{
 ifstream f(argc>1?argv[1]:"regular7_certificate_agent5.txt");req(bool(f),"open certificate");
 int k;cpp_int D;f>>k>>D;req(k==83&&D>0,"header");vector<Row> rs(k);const string alpha="0123456789ABCDEFGHIJKLMNOPQRSTUV";
 cpp_int bound=0;
 for(int i=0;i<k;i++){string a;f>>rs[i].m>>rs[i].w>>a;req(bool(f)&&rs[i].m>=0&&rs[i].m<1024&&rs[i].w>0&&a.size()%2==0,"row format");
  int mx=0;for(size_t j=0;j<a.size();j+=2){auto ix=alpha.find(a[j]);int v=int(a[j+1])-'i';req(ix<32&&v!=0&&v>=-8&&v<=8&&rs[i].f[ix]==0,"flag encoding");rs[i].f[ix]=v;mx=max(mx,abs(v));}
  byType[rs[i].m].push_back(i);bound+=rs[i].w*mx*mx;
 }
 auto hs=reps();int reg=0;
 for(auto&h:hs){bool isreg=true;for(int u=0;u<n;u++){int d=0;for(int v=0;v<n;v++)if(v!=u)d+=arc(n,h.m,u,v);if(d!=3)isreg=false;}h.y=1-64*int(isreg);reg+=isreg;}
 req(reg==3,"regular representatives");prepareMatches();int tight=0;cpp_int mn=0;
 for(size_t j=0;j<hs.size();j++){auto a=coeff(hs[j],rs);cpp_int slack=D*hs[j].y;for(int i=0;i<k;i++)if(a[i])slack-=rs[i].w*a[i];
  if(slack<0){cerr<<"negative slack at representative "<<j<<" "<<slack<<'\n';return 1;}
  if(slack==0)tight++;if(j==0||slack<mn)mn=slack;
 }
 cout<<"PASS "<<hs.size()<<" representatives; all "<<M<<" orientation masks covered; "<<reg<<" regular representatives; "<<k<<" positive rational squares; tight "<<tight<<"; min slack "<<mn<<"\nD="<<D<<"\nsum weight*maxflag^2 numerator="<<bound<<'\n';
 return 0;
}catch(const exception&e){cerr<<e.what()<<'\n';return 1;}}
