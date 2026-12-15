// Exact finite bridge for bounded cycle multiplicities <=2, all lengths >=3.
// Direct primitive-word inversion, multiset factors, triangular inversion,
// exact projective Eulerian brackets, and independent literal permutation counts.
#define main cutoff_certificate_main
#include "independent_eulerian85.cpp"
#undef main
#include <functional>
#include <map>

using Type=std::vector<int>;

std::map<Type,Poly> literal(int n){
 std::map<Type,Poly> result;
 std::vector<int> p(n);std::iota(p.begin(),p.end(),0);
 do{
  std::vector<bool> used(n);Type type;int desc=0;
  for(int i=0;i<n;i++){
   if(i&&p[i-1]>p[i])desc++;
   if(!used[i]){int k=i,len=0;do{check(!used[k],"cycle walk");used[k]=true;k=p[k];len++;}while(k!=i);type.push_back(len);}
  }
  std::sort(type.begin(),type.end());
  bool valid=type.front()>=3;
  for(size_t i=2;i<type.size();i++)if(type[i]==type[i-2])valid=false;
  if(valid){auto it=result.find(type);if(it==result.end())it=result.emplace(type,Poly(n+1)).first;it->second[desc]++;}
 }while(std::next_permutation(p.begin(),p.end()));
 return result;
}

int main(int argc,char**argv){try{
 int N=argc>1?std::stoi(argv[1]):60;
 int low=argc>2?std::stoi(argv[2]):3;
 check(N>=6&&N<=60&&3<=low&&low<=N,"supported range 3..60");
 std::vector<Poly> prim(N+2,Poly(N+1));
 for(int q=1;q<=N+1;q++){
  Z power=1;
  for(int j=1;j<=N;j++){
   power*=q;Z primitive=power;
   for(int d=1;d<j;d++)if(j%d==0)primitive-=prim[q][d]*d;
   check(primitive>=0&&mpz_divisible_ui_p(primitive.get_mpz_t(),j),"primitive necklace divisibility");
   prim[q][j]=primitive/j;
  }
 }
 // Independent count of types from product_j (1+X^j+X^(2j)).
 std::vector<uint64_t> ways(N+1);ways[0]=1;
 for(int j=3;j<=N;j++)for(int n=N;n>=j;n--)ways[n]+=ways[n-j]+(n>=2*j?ways[n-2*j]:0);
 Poly A{1};std::vector<Br> prev;
 uint64_t checked=0,strict=0,weak=0,nonreal=0,gap_signs=0,literal_types=0;
 for(int n=3;n<=N;n++){
  int m=n-1;Poly b(m);for(int i=0;i<m-1;i++){b[i]+=(i+1)*A[i];b[i+1]+=(m-i-1)*A[i];}A=std::move(b);prev=roots(project(A),prev);
  check(prev.size()==size_t(n-2),"Eulerian root exhaustion");
  if(n<low)continue;
  std::map<Type,Poly> brute;
  if(n<=9)brute=literal(n);
  Poly inv(n+1);inv[0]=1;for(int j=1;j<=n;j++)inv[j]=inv[j-1]*(n+j)/j;
  Type part;uint64_t totaln=0,strictn=0;
  std::function<void(int,int,int)> go=[&](int left,int last,int mult){
   if(left==0){
    ++totaln;++checked;
    Poly d(n+1),f(n+1);
    for(int q=1;q<=n+1;q++){
     Z val=1;
     for(size_t i=0;i<part.size();){
      size_t j=i+1;while(j<part.size()&&part[j]==part[i])j++;
      Z p=prim[q][part[i]];
      if(j-i==2){p*=prim[q][part[i]]+1;check(mpz_divisible_ui_p(p.get_mpz_t(),2),"multiset division");p/=2;}
      else check(j-i==1,"multiplicity restriction");
      val*=p;i=j;
     }
     f[q-1]=val;
    }
    for(int j=0;j<=n;j++){
     d[j]=f[j];for(int i=0;i<j;i++)mpz_submul(d[j].get_mpz_t(),d[i].get_mpz_t(),inv[j-i].get_mpz_t());
     check(d[j]>=0,"negative descent coefficient");
    }
    check(d[0]==0&&d[n-1]==0&&d[n]==0&&d[1]>0&&d[n-2]>0,"degree or extreme coefficients");
    if(n<=9){auto it=brute.find(part);check(it!=brute.end()&&it->second==d,"literal permutation mismatch");brute.erase(it);++literal_types;}
    Poly p(d.begin()+1,d.begin()+n-1);
    if(part==Type{3,3}){
     check(p==Poly{3,15,21,1},"(3,3) exact polynomial");
     Z a=p[3],b=p[2],c=p[1],e=p[0];
     Z discriminant=b*b*c*c-4*a*c*c*c-4*b*b*b*e-27*a*a*e*e+18*a*b*c*e;
     check(discriminant<0,"(3,3) discriminant");++nonreal;return;
    }
    if(n==5){check(part==Type{5}&&p==Poly{6,12,6}&&A==Poly{1,11,11,1},"weak case n=5");++weak;return;}
    if(n==3)check(part==Type{3}&&p==Poly{2},"n=3 case");
    if(n==4)check(part==Type{4}&&p==Poly{3,3},"n=4 case");
    auto h=project(p);
    for(int i=0;i<=n-3;i++){
     int expected=(i%2)?-1:1;
     if(sign_at(h,prev[i].lo)!=expected||sign_at(h,prev[i].hi)!=expected){
      std::cerr<<"unexpected interlacing failure n="<<n<<" type";for(int j:part)std::cerr<<" "<<j;std::cerr<<" bracket="<<i<<"\n";
      throw std::runtime_error("strict sign failure");
     }
     gap_signs+=2;
    }
    ++strictn;++strict;return;
   }
   for(int j=last;j<=left;j++){
    if(j==last&&mult==2)continue;
    part.push_back(j);go(left-j,j,j==last?mult+1:1);part.pop_back();
   }
  };
  go(n,3,0);
  check(totaln==ways[n],"type enumeration count");check(brute.empty(),"literal type omitted");
  std::cerr<<"PASS n="<<n<<" types="<<totaln<<" strict="<<strictn<<" cumulative="<<checked<<" signs="<<evals<<"\n";
 }
 check(checked==strict+weak+nonreal,"classification count");
 std::cout<<"PASS n="<<low<<".."<<N<<" types="<<checked<<" strict="<<strict<<" weak="<<weak<<" nonreal="<<nonreal<<" literal types="<<literal_types<<" row-bracket signs="<<gap_signs<<" total signs="<<evals<<"\n";
 return 0;
 }catch(const std::exception&e){std::cerr<<"FAIL "<<e.what()<<"\n";return 1;}}
