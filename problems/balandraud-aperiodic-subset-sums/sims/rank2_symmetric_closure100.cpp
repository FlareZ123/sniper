#define main rank2_main
#include "rank2_certificate100.cpp"
#undef main
// Exact lift check for the four-virtual-copy odd-coset extraction.
bool loss4(I m,I M,const vector<Div>&ds){
 for(auto d:ds){I h=d.h,q=d.q,p2=d.p2,odd=h/(h&-h);if(odd<11)continue;
  for(I a=0;a<=d.a;a+=2){I z=Q(max(0LL,m-a-4),h/p2);if(z>=q)continue;
   if(max(3*M/4,h*z+(q-z)*max(F(a),h-h/p2))<F(m)){cerr<<"loss4 failure "<<m<<" "<<M<<" "<<h<<" "<<a<<"\n";return false;}
  }
 }
 return true;
}
// With an order-six pair +/-a reserved, any nonzero difference in <a>
// can be completed to the involution 3a using <=2 reserve terms.
bool reserve6(I m,I M,I budget,const vector<Div>&ds){
 if(M%3)return true;
 I n=m-2;
 for(I ell=0;ell<=min(n/2,budget-2);ell++){
  I z=ell?max(F(ell),ell>=2?3+ell*(ell-1)/2:ell+1):1;
  for(I i=ell;i<budget-2&&6*z<=M;i++){
   I j=i-ell,del=min(ell,j),env=n-2*del-2*((j-del)/2);
   z=step(z,n-i,exactg(env,0,ds),i);
  }
  if(6*z>M){cout<<"reserve6 pass "<<m<<" "<<M<<" seed "<<ell<<" z "<<z<<"\n";return true;}
 }
 return false;
}
I budget_(I m,I M,const vector<Div>&ds){I lo=-1,hi=m+1;while(hi-lo>1){I mid=(lo+hi)/2;if(impossible(m,M,mid,ds))lo=mid;else hi=mid;}return min({lo,m-maxa(ds),m-1});}
int main(){
 I lossrows=0;
 for(I m=20;m<=172;m+=2){I low=cd(max({0LL,F(m-1)+1,4*(m+1)}),4)*4,high=min(10080LL,4*(F(m)-1)/3);
  for(I M=low;M<=high;M+=4){lossrows++;assert(loss4(m,M,getdivs(m,M)));}
 }
 cout<<"loss4 rows "<<lossrows<<"\n";
 I rows=0,pass=0,res=0,closed=0;
 for(I m=48;m<=172;m+=2){I k=m/2,r=k/2,dmax=max(0LL,(r-3)/3),cmax=(k-1)*dmax;
  I low=cd(max({0LL,F(m-1)+1,4*(m+1)}),4)*4,high=min({10080LL,4*(F(m)-1)/3,F(m)-1+cmax});
  for(I M=low;M<=high;M+=4){bool feasible=false;I dmin=max(3LL,cd(max(1LL,M-F(m)+1),k-1));
   for(I s=24;s<=k;s++){I r=s/2,bound=(s%2)?(r+3)/2:r;if(3*dmin+3<=bound&&M>=s*(s+1)){feasible=true;break;}}
   if(!feasible)continue;
   rows++;auto ds=getdivs(m,M);I budget=budget_(m,M,ds);bool ok=false;
   for(I ell=0;ell<=min(k,budget);ell++)if(cross_interval(m,M,0,0,ell,budget,ds)){ok=true;break;}
   if(ok){pass++;continue;}
   res++;cout<<"res "<<m<<" "<<M<<" "<<dmin<<" budget "<<budget<<"\n";
   // Every feasible s has earliest parity-change radius exactly 3.
   for(I s=24;s<=k;s++){I bound=(s%2)?(s/2+3)/2:s/2;if(3*dmin+3<=bound&&M>=s*(s+1))assert(bound<15);}
   assert(budget>=3&&dmin==3);
   if(reserve6(m,M,budget,ds))closed++;else cerr<<"unclosed "<<m<<" "<<M<<"\n";
  }
 }
 cout<<"rows "<<rows<<" pass "<<pass<<" residual "<<res<<" reserve-closed "<<closed<<"\n";
 assert(res==closed);
}
