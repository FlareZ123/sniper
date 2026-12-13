#define main plus_one_main
#include "plus_one_ratio68.cpp"
#undef main
// Odd reduced denominator p, numerator +2, both small and large deficits.
int main(int argc,char**argv){
 int Pmax=argc>1?atoi(argv[1]):9,Gmax=argc>2?atoi(argv[2]):1,Amax=argc>3?atoi(argv[3]):1,Tmax=argc>4?atoi(argv[4]):18;
 int onlyP=argc>5?atoi(argv[5]):0,onlyA=argc>6?atoi(argv[6]):-1,onlyRev=argc>7?atoi(argv[7]):-1,onlyU=argc>8?atoi(argv[8]):-1;
 long long profiles=0,cells=0,small=0,reverse=0,muexc=0,gexc=0,blocked=0,cexc=0;
 for(int p=5;p<=Pmax;p+=2){if(onlyP&&p!=onlyP)continue;int jh=(p-1)/2;
  for(int g=1;g<=Gmax;g++)for(int a=0;a<=Amax;a++){if(onlyA>=0&&a!=onlyA)continue;
   int k=p*g,d=(a*p+2)*g,D=a*p+2,Z=(p-3)*g,Zlow=(p-2)*g;
   for(int rev=0;rev<=1;rev++)for(int u=0;u<=1;u++){
    if((onlyRev>=0&&rev!=onlyRev)||(onlyU>=0&&u!=onlyU))continue;
    int b=d+k*(u+rev);
    set<int> es{0,1,g-1,g,g+1,2*g-1,2*g,(Z-1)/2,Z/2,(Z+1)/2,(Zlow-1)/2,Zlow/2,(Zlow+1)/2,b-1};
    for(int T=2;T<=Tmax;T++)for(int E:es)if(E>=0&&E<b){
     int M=T*b+1+E,W=M+(rev?-k:k),m=rev?W:M,s=rev?(u+1)*M-b:u*M+b,S=W-d*T-k;
     if(m<=k||S<=0)continue;
     int r=T/p,t=T%p,mu,G,c;
     bool chi=(a?S+E<=Z:S<=g),chiG=S+E<=Z&&b>=(p-1)*g+S,chiLow=S+E<=Zlow&&b>=(p-2)*g+S;
     mu=r+2+(t>=jh+1)-(t==jh+1&&chi);
     if(a){
      if(T<=p-2){G=1;c=3;}
      else if(T==p-1){G=2-int(chiLow);c=4;}
      else{G=max(2,r+(t>=jh)-(t==jh&&chiG));c=max(4,r+2+(t>=jh));}
     }else{
      if(T<=jh||(T==jh+1&&chi)){G=1;c=3;}
      else{G=max(2,r+(t>=1));c=G+2;}
     }
     int H=T+2*p+4;if(H>=63){cerr<<"height too large\n";return 2;}
     int X=M*((d*(T+4)+k-1)/k+4*a+7);
     for(int j=1;p*j+(a?jh:1)<=T;j++){
      int B=0,q=0,v=p*j+jh;
      if(a==0&&b==d){int qi=(M-b+k-1)/k;B=k*qi-(2*p*j+p-1)*g;q=qi+2;}
      else if(v<T){int lo=M-(v+1)*b;B=lo+(g-lo%k+k)%k;q=(B+d*v+k-1)/k+2*(a+1);}
      else if(v==T){B=(a?min(E,Z):0);q=j*D+a*(jh+2)+3;}
      else {q=2*j+3;}
      if(B>=0&&B<M)X=max(X,q*M+(rev?-B:B));
     }
     auto z=run(m,k,s,H,X);profiles++;cells+=z.cells;small+=(a==0);reverse+=rev;muexc+=chi&&t==jh+1;gexc+=(a&&((t==jh&&chiG&&T>=p)||(T==p-1&&chiLow)));blocked+=(a&&((t==jh&&S+E<=Z&&!chiG&&T>=p)||(T==p-1&&S+E<=Zlow&&!chiLow)));cexc+=(c>G+2);
     uint64_t want=(1ull<<(G+1))-2;
     if(z.mu!=mu||z.gaps!=want){cerr<<"FAIL p="<<p<<" a="<<a<<" g="<<g<<" T="<<T<<" rev="<<rev<<" u="<<u<<" E="<<E<<" S="<<S<<" mu "<<z.mu<<" vs "<<mu<<" gap "<<z.maxgap<<" vs "<<G<<" gaps="<<z.gaps<<" want="<<want<<" witness="<<z.xmu<<","<<z.hmu<<" / "<<z.xgap<<","<<z.hgap<<" c="<<c<<"\n";return 1;}
    }
   }
  }
 }
 cout<<"PASS profiles="<<profiles<<" cells="<<cells<<" small="<<small<<" reverse="<<reverse<<" mu_exceptions="<<muexc<<" gap_exceptions="<<gexc<<" blocked="<<blocked<<" catenary_separations="<<cexc<<"\n";
}
